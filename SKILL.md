---
name: llm-tools-wiki
description: Query a personal knowledge base of the latest LLM tools, models, frameworks, and what people are saying about them — built from YouTube videos across 10 watched channels (Karpathy-pattern wiki at github.com/drpie34/video-farmer). Use when the user asks about LLM tools (Claude Code, Codex, Cursor, Opus 4.7, GPT 5.5, Claude Design, OpenClaw, etc.), what creators are saying ("what does Nate Herk think about X", "what's Karpathy's take on Y"), recent trends in AI coding tools, or comparisons between tools. Activate broadly for any "what's the latest with X" / "who's bullish on Y" / "is X any good" question about LLM tooling.
---

# LLM Tools Wiki

A personal knowledge base of the latest LLM tools and resources, built from YouTube videos. Pattern: Karpathy's LLM wiki — raw transcripts ingested into a curated wiki of video summaries, tool pages, and people pages with full cross-references.

**Repo:** https://github.com/drpie34/video-farmer (private)
**Local clone:** `~/.local/share/llm-tools-wiki/`

## Bootstrap (run on every invocation)

```bash
WIKI_DIR="$HOME/.local/share/llm-tools-wiki"
if [ ! -d "$WIKI_DIR/.git" ]; then
  git clone https://github.com/drpie34/video-farmer.git "$WIKI_DIR" 2>&1
else
  git -C "$WIKI_DIR" pull --quiet --ff-only 2>&1 || true
fi
```

This clones on first use, pulls on subsequent uses. Pulls are cheap (~200ms when no changes). Works offline once cloned.

## Wiki layout

After bootstrap, `$WIKI_DIR` contains:

- **`raw/youtube/`** — immutable raw entries (one per ingested video). Each has frontmatter (video_id, url, title, channel, upload_date, duration_seconds, transcript_source), per-frame visual notes (~80 telegraphic bullets per video with timestamps), and the full timestamped transcript. Rich source data — use when you need quotes, on-screen evidence, or specific timestamps.
- **`wiki/videos/<YYYY-MM-DD>-<slug>.md`** — one summary page per video. Contains 3–5 takeaways, notable quotes with timestamps, and links to every tool/people page touched.
- **`wiki/tools/<slug>.md`** — one page per tool/framework/model/project (e.g. `claude-code.md`, `opus-4-7.md`, `codex.md`, `claude-design.md`). Has "what it is", "current state", and a chronological "Mentioned in" list of every video that discusses it.
- **`wiki/people/<slug>.md`** — one page per notable creator/host/guest (e.g. `nate-herk.md`, `andrej-karpathy.md`, `riley-brown.md`). Has "what they do", "associated tools", and an "Appeared in" list.
- **`wiki/index.md`** — catalog of every video / tool / person with one-line summaries. Always read this first to find candidates.
- **`wiki/log.md`** — append-only timeline of ingests + queries + lints.
- **`CLAUDE.md`** — the schema (architecture, operations, conventions).

## Query operation

Per the wiki's own CLAUDE.md, queries follow this flow:

1. **Read `wiki/index.md` first** to find candidate pages — the index has every tool, person, and video with a one-liner so you can identify what's relevant fast.
2. **Drill into the relevant pages.** For "what's the deal with Tool X" → read `wiki/tools/X.md` first, then follow its "Mentioned in" list to the most relevant video pages. For "what does Person Y think about Z" → read `wiki/people/Y.md`, find videos where they discuss Z.
3. **Answer with citations.** Link back to the specific `wiki/videos/...` pages (use the GitHub URL: `https://github.com/drpie34/video-farmer/blob/main/wiki/videos/<file>.md`). Pull verbatim quotes from raw transcripts (`raw/youtube/<file>.md`) with `[mm:ss]` timestamps when the user wants a strong claim or a direct quote.
4. **Offer to file a synthesis page** if the answer is substantive (a comparison, a take worth keeping). Suggest creating `wiki/comparisons/<a>-vs-<b>.md` or `wiki/syntheses/<topic>.md` and committing it back. Don't auto-commit — confirm with the user first since their local environment may not have push access.

## Style of answer

- **Concrete.** Cite specific videos and timestamps. "Nate Herk's April 18 video [link] argues at [04:30] that ..." beats "creators generally think...".
- **Disagreement-aware.** When tool pages have multiple "Mentioned in" entries, those videos may disagree. Surface the disagreement: "Riley Brown calls Codex superior in [video], but Matt Maher's [video] benchmarks Opus 4.7 ahead."
- **Recency-aware.** The wiki dates its claims. A "current state" line saying "GA as of April 2026" is stale by Q3 2026. Flag dates in your answer so the user can judge freshness.
- **Don't invent.** If the wiki doesn't cover something, say so. Don't infer from training data and pass it off as wiki content.

## When to suggest writes

The user may ask follow-ups that would produce useful new pages:
- "Compare Claude Code vs Codex" → offer to file `wiki/comparisons/claude-code-vs-codex.md`
- "Summarize what changed in April for AI coding" → offer to file `wiki/syntheses/april-2026-ai-coding.md`
- "Who are the top voices on agent design?" → offer to file `wiki/syntheses/agent-design-voices.md`

If the user agrees, write the file in the local clone, commit, and push. Note that push may fail if the user lacks credentials on this machine — fall back to printing the content for them to paste.

## Anti-patterns

- Don't read every video page when the index can narrow it. The corpus is 116+ videos.
- Don't quote entire transcript sections. Pull short verbatim phrases with timestamps.
- Don't update the wiki without confirming with the user — `raw/` is immutable, and `wiki/` changes are decisions.
- Don't claim the wiki is up-to-date without checking the most recent `wiki/log.md` ingest entry. If the latest ingest is weeks old, say so.
