---
name: docs
description: Looks up current library or framework documentation through the Context7 MCP server. Use before writing code that uses a third-party library, when debugging library behaviour, or when the user asks how a library works.
argument-hint: "<library-name> [topic]"
---

Look up documentation for `$ARGUMENTS`. Requires the Context7 MCP server (https://github.com/upstash/context7).

1. Call `mcp__context7__resolve-library-id` with the library name and what you need. Pick the result with the best name match, reputation and snippet count.
2. Call `mcp__context7__query-docs` with that ID and one specific question, for example "async session management". Pass the version the project uses when you know it.
3. Use the exact signatures from the docs, not from memory. When the docs contradict what you assumed, the docs win.

Rules:
- Look up signatures, parameters, defaults, deprecations and version differences. Skip it for plain language syntax and code that only uses APIs already in the project.
- At most 3 calls to each tool per question.
- If Context7 is unavailable or has no match, say so, then check the official docs or say what is unverified.
- Never put secrets or private code in a query.
