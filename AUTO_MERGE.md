# Auto-merge rules: dotfiles

An automated merge check reads this file from the base branch of a pull request. The check runs in
shadow mode: it reports whether it would merge a pull request or hand it to a maintainer, and it
merges nothing.

**No pull request in this repo can pass. A maintainer reviews and merges every one.**

## Why

- This is a chezmoi source repo. Its files become shell startup files, git and ssh config, agent
  settings and hooks, and background services in the home directory. The `run_*` scripts execute
  during `chezmoi apply`.
- A merge to main runs nothing on GitHub. A machine that already uses the repo gets the change when
  it next pulls and applies. A new machine gets it at once, because `bootstrap.sh` clones main and
  applies it.
- The repo has no CI, so nothing tests a change.

## What has to exist before this changes

CI that runs on every pull request, for example shell linting plus a `chezmoi apply` into an empty
home directory on Linux and macOS. The check would then be listed in `required_checks`, and
`allow_paths` could start with the README.

The values below refuse every pull request three ways: by size, by `allow_paths` and by
`deny_paths`. An empty `required_checks` list alone would refuse nothing.

`.chezmoiignore` lists this file, so chezmoi does not install it into the home directory.

```yaml
max_changed_lines: 0  # any change is over the limit
max_changed_files: 0  # any file is over the limit
required_checks: []  # this repo has no CI
allow_paths: []  # nothing is allowed
deny_paths:
  - "**"  # everything needs a maintainer
deny_kinds:
  - new_or_bumped_dependency  # any package manifest or lockfile change
  - test_deleted_skipped_or_loosened  # deleted test, added skip or only, or fewer assertion lines
  - expected_value_edited  # a removed or edited assertion line in a test file
  - route_action_added_or_changed  # this repo has no routes, so the default pattern applies
  - missing_issue_reference  # the body must say Refs #n to an issue labelled agent
```
