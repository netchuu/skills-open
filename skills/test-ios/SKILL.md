---
name: test-ios
description: Builds and runs an iOS app's unit tests on a Simulator, scheme by scheme, and reports the results. Use after Swift changes, or when asked to run the iOS tests.
argument-hint: "[optional: scheme]"
---

# Run the iOS tests

1. **Find the project.** `xcodebuild -list` in the folder with the `.xcworkspace` or `.xcodeproj`. If there is a `project.yml`, run `xcodegen generate` first. CLAUDE.md may name the schemes to run.
2. **Pick a Simulator.** `xcrun simctl list devices available`. Use its UDID, not "booted", when other sessions may share the Mac.
3. **Test** `$ARGUMENTS`, or each scheme with tests, one after another:
   ```bash
   xcodebuild test -project <App>.xcodeproj -scheme <Scheme> -destination "id=<UDID>" -quiet
   ```
   Use `-workspace` when there is one. Logic in a Swift package runs faster with `swift test` in its folder, when it builds for macOS. With an Xcode MCP server connected, use its test tool instead.
4. On a **build** error, show the error lines and stop. On a test failure, go on with the other schemes.

App extension tests (widgets, Screen Time, share) run on the Simulator; Xcode refuses tool-hosted tests for extensions on a device.

Report:

| Scheme | Run | Passed | Failed |
|---|---|---|---|

Then each failure with its file, line and message.

- **0 tests run**: the scheme has no test target. Check the scheme or run `xcodegen generate`.
- **Simulator not found**: pick another from the list.
- **Text mismatch**: check the language the Simulator and the test expect before changing either.
