---
name: feature
description: Takes a new feature from spec to tested code, contract first. Writes a spec, lands the shared contract (API types, fixtures), then runs a builder agent and an independent tester per area, a fix loop and integration. Use when the user types /feature <name>, or asks to start, spec or plan a feature that spans several parts of a codebase.
argument-hint: "<kebab-case-name>"
---

# /feature <name>: spec, contract, build, test

Stop and ask when the spec leaves a product decision open. Don't guess what users will see.

1. **Look around.** Read CLAUDE.md, recent commits, who else is working (`ListAgents`, `git worktree list`), and the code the feature touches on every side: API, storage, each client. Continue an existing spec instead of starting a new one.
2. **Worktree.** `git worktree add ../<repo>-<name> -b feat/<name> origin/<main>`. Work there, never in the user's main checkout.
3. **Spec.** Write `docs/features/<name>.md` (or where the project keeps specs):
   - what and why, and the exact words users see, error messages included;
   - the contract: each endpoint, event and field with its shape. New fields are optional, so old clients keep working;
   - the changes per area, tests per area named concretely, and a status table.

   Show the user the what and why, the words and the contract. Settle open questions before writing code.
4. **Contract.** Land the shared types, example fixtures and server side with tests first, so every client builds against something real.
5. **Build.** One background agent per remaining area, each in its own worktree. Give it the spec, the files to look at, the patterns to copy, the checks to run, and "reply done or blocked".
6. **Test.** When an area is done, a fresh agent that didn't build it runs `/test-feature <name> <area>`.
7. **Fix loop.** Send failing tests to that area's builder, then have the tester re-run. After two rounds, stop and show the user what is open.
8. **Integrate.** Rebase on the main branch, run the full checks and the feature's end-to-end tests, update the spec's status and run `/up` for the docs. Push or open a pull request the way the project does it.
9. **Release** only after the user says yes (`/release`).
10. **Clean up** the worktrees and branches that are clean and merged. Name the ones that stay.

Give the user one line at each step.
