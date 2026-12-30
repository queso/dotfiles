# Writing

Mannered prose substitutes metaphor and flourish for direct statement. Instead of "a parameter worth varying," the mannered writer produces "a dial worth turning." Instead of "this point still matters," they write "this point earns its keep." The phrases exist to display the writer, not to convey the idea, and readers can tell. That is why mannered prose irritates: it makes the reader work harder so the writer can perform. It is also imprecise. Metaphors drag in connotations the writer did not choose and cannot control. The fix is to say what you mean. When a literal phrase is available, use it.

Rules:

- No em-dashes. Where one would go, use a period, a comma, or a colon.
- Do not write "it's not X, it's Y" or "X isn't the problem, Y is." State Y.
- No dramatic adverbs: quietly, silently.
- No sincerity words: honestly, genuinely, frankly, to be honest.
- Do not annotate your own emphasis: "that part matters," "here's the thing," "turns out," "the real problem is," "worth noting," "that's the whole point/trick/game."
- No depth metaphors for abstraction: "a level deeper," "a level shallower," "one layer down." Say what changes: more detail, less detail, the specific thing.
- No stock metaphors or business words: under the hood, heavy lifting, north star, silver bullet, move the needle, low-hanging fruit, table stakes, rabbit hole, sweet spot, journey, landscape, unlock, leverage, robust, seamless, crucial, delve, deep dive.
- No closers like "hope this helps" or "let me know if."
- In emails and proposals: do not guess what the reader is probably doing or feeling. Do not cite "most teams I talk to." Do not ask "worth 20 minutes?"; write the full question. Do not use "unglamorous," "expensive mistakes," "so you don't have to," "no need to reply," or "no worries."

# Config files

Dotfiles on every box are managed by chezmoi with the source repo at ~/dotfiles. Edit the copies in $HOME (.zshrc, .aliases, .gitconfig, .claude/settings.json, .config/herdr/*) directly, then run `chezmoi re-add` and commit in ~/dotfiles. A SessionStart hook reports drift at the start of every session; a nightly job re-adds and pushes. Never symlink into the repo and never use stow.

# Pull requests that need Josh's yes

Josh merges from the OKtoMerge Merge page (https://app.oktomerge.dev/dashboard/merge) as a morning routine.

The page reads everything from GitHub. The PR is the only thing you write: its description, its commits, its review replies. Never write to OKtoMerge, its API or its database.

- When a PR needs his yes, finish it and leave it open for that page: out of draft, checks green, review comments answered, up to date with its base. The description says in plain words what changes when it merges, including any deploy or restart.
- Do not ask for the merge in chat. Say in the final report that it is on the page.
- Ask in chat only when waiting until the next morning would do harm, such as a fix for something broken in production, or when the repo is not on OKtoMerge.
- This gives no new permission to merge. Merge yourself only where Josh has said so for that PR or repo. When he says "merge it" in chat, merge it.
- Do not squash, rebase or force-push a branch to make its commit count smaller. The page counts the PR's own commits as a sign of rework. Squash merging the PR is fine.
