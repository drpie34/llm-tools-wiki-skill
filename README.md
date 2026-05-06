# llm-tools-wiki skill

A Claude Code skill that queries a personal Karpathy-style knowledge base of LLM tools, models, and creator opinions, built from YouTube videos.

The wiki itself lives at [drpie34/video-farmer](https://github.com/drpie34/video-farmer) (private). This repo just distributes the skill instructions so any machine can use it.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/drpie34/llm-tools-wiki-skill/main/install.sh | sh
```

Requires git auth for the private wiki repo (`gh auth login` if you have GitHub CLI). If auth isn't set up, the skill installs anyway and the first invocation will surface the error.

## What it does

When you ask Claude Code something like:

- "What's the latest with Claude Code?"
- "Who's bullish on Codex vs Opus 4.7?"
- "Are there open-source alternatives to Claude Design?"

…the skill activates, pulls the wiki fresh from GitHub, and answers from your curated knowledge base with citations back to specific videos and timestamps.

## How it works

1. Skill file lives at `~/.claude/skills/llm-tools-wiki/SKILL.md` after install.
2. On every invocation, the skill auto-clones (first time) or `git pull`s the wiki to `~/.local/share/llm-tools-wiki/`.
3. Reads `wiki/index.md` first to find candidate pages.
4. Drills into tool / people / video pages.
5. Cites verbatim quotes from raw transcripts with `[mm:ss]` timestamps.

## Updating the skill

```sh
curl -fsSL https://raw.githubusercontent.com/drpie34/llm-tools-wiki-skill/main/install.sh | sh
```

Re-running install.sh overwrites SKILL.md with the latest version from main and leaves your local wiki clone alone.

## Uninstall

```sh
rm -rf ~/.claude/skills/llm-tools-wiki ~/.local/share/llm-tools-wiki
```
