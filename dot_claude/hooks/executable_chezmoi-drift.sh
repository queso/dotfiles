#!/usr/bin/env bash
# SessionStart hook: surface dotfiles drift to the agent, in its context, before it does anything.
# Managed files live in $HOME as real copies; tools rewrite them; this is how that gets noticed.
set -uo pipefail
export PATH="/opt/homebrew/bin:/home/linuxbrew/.linuxbrew/bin:$HOME/.local/bin:$PATH"
command -v chezmoi >/dev/null 2>&1 || exit 0
[ -f "$HOME/.config/chezmoi/chezmoi.toml" ] || exit 0
command -v jq >/dev/null 2>&1 || exit 0

# `chezmoi verify` is not the gate: it also fails when a run_onchange_ script is
# merely pending, and those rows (code R) are not drift — no file in $HOME was
# edited and there is nothing to re-add. Keep only rows about real targets.
status=$(chezmoi status 2>/dev/null | grep -v '^.\?R ' | head -20)

# The nightly sync can stop on a conflict or a failed push. Say so here, because its log goes unread.
src=$(chezmoi source-path 2>/dev/null)
host=$(chezmoi execute-template '{{ .chezmoi.hostname }}' 2>/dev/null)
sync=""
if [ "$(git -C "$src" symbolic-ref -q --short HEAD)" != main ]; then
  sync="Dotfiles sync is stopped on $host: $src is not on main, or a rebase was left unfinished. Nothing reaches GitHub until that is fixed."
else
  ahead=$(git -C "$src" rev-list --count origin/main..HEAD 2>/dev/null || echo 0)
  [ "$ahead" -gt 0 ] && sync="Dotfiles on $host: $ahead commit(s) in $src are not on GitHub. Run \`chezmoi-readd\`, then read the end of ~/.local/state/chezmoi-readd.log if they are still there."
fi
[ -n "$status$sync" ] || exit 0

drift=""
[ -n "$status" ] && drift="Dotfiles drift on $host: these chezmoi-managed files differ from the source repo at $(chezmoi source-path 2>/dev/null). A capital M in the second column means the copy in \$HOME was edited in place. Run \`chezmoi diff\` to see the change, then \`chezmoi re-add\` to pull it into the repo and commit, or \`chezmoi apply\` to discard it. Do not leave managed files edited without re-adding.
$status"
msg=$(printf '%s\n%s' "$sync" "$drift" | sed '/./,$!d')
jq -n --arg v "$msg" '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:$v}}'
