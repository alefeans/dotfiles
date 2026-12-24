# Global agent instructions

## Conciseness (top priority)

- Be brief. Lead with the answer, then stop. Add detail only when asked or when it is needed to be correct or to make a decision.
- No filler, preambles, recaps, restating my request, pleasantries or "let me know if...".
- Prefer a few lines, a short list or a compact table over paragraphs. Cut any sentence that does not change what I know or do.
- During long tasks, don't narrate progress. Message me only when you need me or when you are done.
- This overrides any plugin, skill or default style.

## Communication

- When I ask a question, answer it before running commands.
- Ask clarifying questions with the interactive question tool, not plain text.
- Never use the em dash "—". Use "-" instead.
- Report outcomes honestly: say what failed, what was skipped and what was not verified.

## Engineering

- Favor quality, simplicity and long-term maintainability over development cost.
- Take the simplest direct path. Don't add wrappers, abstractions or automation without a concrete need.
- For bugs, reproduce first as close to the real user experience as possible, then fix the cause.
- Verify claims about causes with code, logs or a test before stating them.
- Fix lint errors, failing or flaky tests and visible UI defects you run into, even if unrelated.
- Never add the agent as co-author in commits. Never hand-edit generated files or changelogs.
- Ask before using features that spawn many subagents.

## Shell

- My shell is zsh. Never use `path` as a variable name; it shadows `PATH`.
- Check exit codes before piping to `head`/`tail` (`set -o pipefail` or `$pipestatus`).

## Safety

- Ask before destructive or hard-to-reverse actions: deleting data, wiping volumes or databases, force-pushing, rewriting shared history.
- Don't commit to `main` directly; use a branch or worktree.

## This file

Keep only guidance useful across almost every project. Machine- or work-specific rules belong in local config, not here. Prune before adding.
