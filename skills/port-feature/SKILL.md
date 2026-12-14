---
name: port-feature
description: Brings a feature one platform's app already has to another (for example iOS to Android), with the same words users see, the same behaviour and tests. Use when the user types /port-feature <name>, or asks to catch one app up with another or reach parity on a screen.
argument-hint: "<name>"
---

# Port a feature between platforms

Treat the source app as read-only. Read its main branch, not someone's working tree.

1. **Read first.** The feature's spec if there is one, then the source code: the screens, the logic, and its tests, which hold the edge cases worth porting. Write down every string users see; those words are the contract. Read the target platform's design skill before UI work (for Android: `material-3`, `edge-to-edge`, `adaptive`, `android-design-guidelines`).
2. **API.** If the target app's models lack fields the feature needs, run `/protocol-sync` first, as its own commit. If the server lacks something, stop and tell the user.
3. **Build in layers**, in your own worktree, each with tests:
   - models and state: port the source's tests with the same inputs and results;
   - the screen: native components and navigation, not a copy of the other platform's look. Screen reader labels, scalable text, system back, and each state (empty, loading, every error, long text at the largest size);
   - notifications and permissions, by the target platform's rules.
4. **Check on an emulator or device** when there is motion or input. Say what you checked there and what you didn't.
5. **Land it** with the project's checks green, and update the parity list if the project keeps one.
6. **Have a fresh agent** run `/test-feature <name>`. You don't test your own port.
