---
name: ue-research
description: Focused web research before a technical decision in an Unreal Engine project, or before writing a system from scratch. Use when choosing render settings, algorithms, plugins, asset pipelines or AI and physics approaches, or when existing code might already solve the task.
argument-hint: "[the decision or system]"
---

Goal: the best result per millisecond of frame time, or a proven implementation to reuse.

1. Read the engine version from the `.uproject` file and the target hardware from the project's docs.
2. Run 3 to 6 precise searches in parallel, each with the engine version and the exact feature or class name. Use a subagent when more than a few pages must be read.
3. Sources, in order of trust: dev.epicgames.com docs and release notes, forums.unrealengine.com, Epic's GitHub and plugin issue trackers, Unreal Fest and GDC talks, known engineering blogs, r/unrealengine. Prefer recent sources. Treat advice for an older major version as unverified.
4. **Reuse check.** Look for working code: permissively licensed GitHub projects, free Fab plugins, Epic samples (Lyra, Game Animation Sample, City Sample, Content Examples). Check licence, engine version and last update.
5. Compare 2 or 3 options on quality, GPU time and VRAM on the target hardware, stability in this version, and effort.
6. Answer in 3 to 5 lines with the choice, why not the others, and the source URLs. Record it in the project's decision log, if it has one, when it affects the frame budget or architecture.
