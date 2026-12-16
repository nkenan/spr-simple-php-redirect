# Backlog

## Dynamic base path (rules 1.31.0, owner 2026-12-15)

Status: **not checked yet** — it is unknown whether this application can run in a subpath of a
domain. Until this item is done, no deployment may assume subpath operation.

1. Check whether the application works under a dynamic base path, not only at the domain root.
   The places a fixed root breaks: generated links and redirects, asset URLs and form actions,
   cookie and session path, the router prefix, and absolute paths written into templates or JavaScript.
2. Where it is fixed to the root, retrofit it: one `base_dir` (or this stack's equivalent) derived
   from the request at runtime, never hard-coded, with every link and asset built from it.
3. Add a test that the application answers correctly when served from a subpath.
4. Replace the status line above with the result.
