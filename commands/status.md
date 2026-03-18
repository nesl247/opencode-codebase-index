---
description: Check if the codebase is indexed and ready for semantic search
---

Run the `index_status` tool to check if the codebase index is ready.

User input: $ARGUMENTS

Parse optional parameters:
- `project=X` or a bare repo/directory name → set project (target a specific repo subdirectory)

This shows:
- Whether the codebase is indexed
- Number of indexed chunks
- Embedding provider and model being used
- Current git branch

Examples:
- `/status` → check status for current directory
- `/status my-app` → check status for the "my-app" project

If not indexed, suggest running `/index` (with the same project if specified) to create the index.
