---
name: realism-check
description: Checklist to push a game environment, material, lighting or prop change toward photoreal quality while staying inside the frame budget. Use before finishing a visual or content task in Unreal Engine or a similar renderer.
---

Read the project's target first: resolution, frame rate, minimum GPU and VRAM. If there is none, ask. Then check, fix, and report only the failures you fixed:

- **Scale.** True 1:1. Measure against the reference: a door is about 0.9 × 2.05 m, a room 2.5 to 3 m high.
- **Materials.** Albedo in physical ranges (no pure black or white). Roughness varies. Normal or height detail is present. Displacement for close-up ground.
- **Wear.** Dirt, stains, cracks, scuffs and edge wear. Grime in corners and at floor and wall joints.
- **Set dressing.** Clutter that matches the reference photos: signage, bins, cables, posters, leaves. No empty clean boxes.
- **Lighting.** A physically correct sun and sky for the location's latitude, date and time. Correct light units. Fixed exposure when comparing. No light leaks.
- **Post.** A filmic tonemapper and a restrained grade matched to the reference. No heavy bloom, chromatic aberration or vignette.
- **Reference.** A side-by-side screenshot against the reference photo, listing the differences.
- **Budget.** GPU time (`stat gpu` in Unreal) and VRAM stay within the target. If over, cut what people notice least first.
