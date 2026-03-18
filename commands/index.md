---
description: Index the codebase for semantic search
---

Run the `index_codebase` tool with these settings:

User input: $ARGUMENTS

Parse the input and set tool arguments:
- force=true if input contains "force"
- estimateOnly=true if input contains "estimate" 
- verbose=true (always, for detailed output)
- project=<name> if input contains "project=<name>" or a bare directory/repo name that isn't a keyword (e.g., `/index my-app` → project="my-app")

Examples:
- `/index` → force=false, estimateOnly=false, verbose=true
- `/index force` → force=true, estimateOnly=false, verbose=true
- `/index estimate` → force=false, estimateOnly=true, verbose=true
- `/index my-app` → project="my-app", force=false, estimateOnly=false, verbose=true
- `/index my-app force` → project="my-app", force=true, estimateOnly=false, verbose=true

IMPORTANT: You MUST pass the parsed arguments to `index_codebase`. Do not ignore them.

Show final statistics including files processed, chunks indexed, tokens used, and duration.
