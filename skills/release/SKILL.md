---
name: release
description: Releases a project from its main branch with the checks releases usually miss. Covers packages and CLIs, GitHub releases, iOS (TestFlight and App Store) and Android. Use when the user types /release, or asks to release, publish or tag a version.
argument-hint: "[what] [version]"
---

# /release: release from main

Releases are outward-facing and hard to undo. Say what will be published, where, and get a yes before any tag push, publish command or store upload.

Read the project's release docs and scripts first. They win over the generic steps here.

## 1. Start clean

`git fetch --tags origin`, then a worktree at the latest main branch. Read `git log --oneline <last tag>..origin/<main>`. Nothing users can see: say so and stop. Ask which part ships, and the version, if the user didn't say: patch for fixes, minor for features, major for breaking changes.

## 2. Gates

All must pass. Otherwise stop and say which failed:
- the full test suite, locally. If you run it again after a failure, say so;
- CI is green on the main branch (`gh run list --branch <main> --limit 3`). A local pass doesn't prove it;
- the version is higher than the last published one everywhere it is written;
- the public README and install instructions match what is being released, and the install command works;
- signing keys and secrets exist. Check names only, never print values.

Say which features were checked on a real device and which were not.

## 3. Release, after the yes

- **Package or CLI:** bump the version, build, sign, publish, then install it from the public source and run `--version`. Check which release is marked Latest.
- **GitHub release by tag:** `git tag -a vX.Y.Z -m "<name> X.Y.Z" && git push origin vX.Y.Z`, then `gh run watch`. Never move or delete a pushed tag without asking.
- **iOS:** raise the build number past the last upload, archive and upload, and wait until the build is processed. TestFlight: write "What to Test" in plain sentences, add the groups, and check each group can install. External groups need beta review first. App Store: don't replace a build that is waiting for review unless asked; it restarts the wait.
- **Android:** raise `versionCode`, sign with the same key as before (compare the certificate fingerprint, or phones can't update), upload the AAB or APK.

Release notes are plain sentences for users, not commit messages.

## 4. Land and report

Push the version commit, run `/up`, remove the worktree. Report what was published with links, the version, what testers can install now or what it waits for, and anything skipped.
