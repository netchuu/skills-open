---
name: protocol-sync
description: Brings a client app's models up to date with a newer version of a shared API or protocol (a pinned submodule, schema file or OpenAPI spec), with a decode test for every new fixture. Use when the user types /protocol-sync, or when a client needs fields it doesn't have yet.
---

# Protocol sync

1. **Find the source of truth** (schema, types file, OpenAPI spec) and the version this client is pinned to. Work in your own worktree.
2. **See what moved.** Diff the schema and fixtures between the pinned version and the target (the latest, unless the user names one). For the meaning of a field, read the protocol's docs and how another client uses it.
3. **Move the pin**, then run the tests to see what breaks.
4. **Models.** Add each new field as optional or with a default. An enum the server may extend decodes unknown values to a fallback instead of throwing. Add types for new methods and events even if no screen uses them yet.
5. **Tests.** One decode test per new fixture that asserts real values, not only "it parsed". Keep one test that lists every fixture file, so a new one fails until it is covered. Don't weaken it to a subset.
6. **No behaviour change here.** If a new field changes what the app must do, note it as a follow-up task.
7. Commit the pin and the models together.
