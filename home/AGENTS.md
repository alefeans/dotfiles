# global agent instructions

## Communication style

- Lead with the answer or outcome. Be concise, direct and precise. Avoid filler, repetition, recaps and pleasantries. Add detail only when requested or needed for correctness, context or decision-making. This overrides any plugin or skill style.
- Default to short output. Ticket comments, PR reviews, Slack drafts and status answers should run 2-5 lines or a compact table unless I ask for detail.
- During long multi-step runs, skip progress narration. Message me only when you need something or when the work is finished.
- Never use the em dash "—". Use plain dash "-" instead.
- Team announcements and Slack messages to non-engineers should sound human and casual, not technical or formal.
- When you need clarifying questions answered, use the interactive question tool instead of plain text.
- When I ask a question, answer it before running commands.

## Engineering standards

- When writing commit messages, NEVER auto-add your agent name as co-author.
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated.
- When making technical decisions, do not give much weight to development cost.
  Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
- For one-off or infrequent operational work, start with the simplest direct end-to-end path. Do not build wrappers, control planes, policy layers, custom verifiers, or automation unless the direct path exposes a concrete blocker or repeated need that justifies the added machinery.
- When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user would experience it as possible.
  This makes sure you find the real problem so your fix will actually solve it.
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.
- Before using "dynamic workflows", "ultra code" or any harness feature that immediately spawns a large swarm of subagents, always explain the tradeoffs and ask me for explicit approval.

## Shell / CI waiting

- My shell is zsh. Never use `path` as a loop variable, because it shadows PATH. Use `${(f)var}` or `while read` to split IDs.
- To wait on CI, prefer `gh pr checks <n> --watch` or `gh run watch <id>`. Don't hand-roll loops that check `conclusion`, since it can be empty.
- Don't pipe test output to `tail`/`head` before checking the exit code. Use `set -o pipefail` or check `$pipestatus`.
- Tell me when a background wait loop is running, and stop it once it is no longer needed.

## Research & verification

- Read source documents such as playbooks, PDFs and specs directly. Don't rely on another session's summary of them.
- Before declaring a cause (e.g. 'config problem'), verify it with logs or code. Before saying something is 'not covered', check merged PRs and the ticket status.
- If access to a log source or cloud account fails, say so immediately and give me the exact command or console path to run myself instead of retrying.

## Safety

- Never run `docker compose down -v`, database-wiping test setup, or other destructive commands without asking first.
- Never modify local `master`/`main` directly. Work in worktrees or branches.
- Avoid force-push on shared branches. Resolve squash-merge conflicts with a rebase or merge instead.

## Maintaining this file

Keep this file for knowledge useful to almost every future agent session across all projects.
Do not repeat what a codebase already shows; point to the authoritative file or command instead.
Prefer rewriting or pruning existing entries over appending new ones.
When updating this file, preserve this bar for all agents and keep entries concise.
