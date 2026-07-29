# Patches

Fork patches re-applied on top of upstream `main` (branch `hacks-rebase`). Each entry names the file(s) where the patch lives.

- **Lower truncation defaults** — less context wasted on excessive tool output (ref: https://github.com/earendil-works/pi/issues/7066).
  `DEFAULT_MAX_LINES = 200` and `DEFAULT_MAX_BYTES = 8 KB` in `packages/coding-agent/src/core/tools/truncate.ts`. All tools (read, bash, grep, find) pick the values up through that module.

- **Disable compaction thinking** — thinking slows compaction down with no value added.
  `packages/coding-agent/src/core/agent-session.ts`: `_runDefaultCompaction` passes `undefined` as the thinking level instead of `request.thinkingLevel`. Upstream replaced the old per-call argument with this single choke point, so the patch moved with it.

- **Fix read tool line count** — files ending in a newline were counted as one line too many (https://github.com/earendil-works/pi/issues/7329; upstream closed it without a fix, PR #8623 unmerged).
  `packages/coding-agent/src/core/tools/read.ts`: the buffer path subtracts the phantom trailing element from `totalFileLines`, and the streaming path (added upstream after the fork was written) tracks an `endsWithNewline` flag from the last non-empty chunk. Only the reported count changes; displayed content is untouched.

- **Dropped: filter thinking blocks from compaction** — upstream `15e7bdc14` now excludes thinking from compaction input with a stronger rationale; the fork's filter is redundant.

- **Dropped: prefill KV cache after compaction** — replayed the post-compaction context once with a single-token request to warm the provider prompt cache. Tested in practice: no measurable effect, so the hack was removed (including its faux-provider and test-helper workarounds).
