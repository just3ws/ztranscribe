---
name: ztranscribe-core-instructions
scope: ztranscribe repository
audience: all coding agents
canonical: true
---

# AGENTS.md — Core Context for AI Agents

`ztranscribe` is the standalone Apple Silicon audio/video transcription and speaker diarization engine consumed by `zdots` (`~/.config/zsh`) and `media-pipeline`.

## Non-Negotiable Rules

- **Sole Authorship & No AI Attribution, Anywhere:** **Mike Hall `<mike@just3ws.com>` (`just3ws`) is the sole author** of this repository. Never add `Co-Authored-By:` trailers naming an AI tool or model, "Generated with …" lines, 🤖 badges, `Claude-Session:` / session links, or "written by AI" notes in commits, PRs, code, or docs. Enforced via `.githooks/commit-msg` (`git config core.hooksPath .githooks`).
- **Signed Commits:** All commits must be signed with the operator's 1Password SSH key. Never bypass signing (`--no-gpg-sign` is forbidden).
- **Astronomicon Epoch:** Keep `VERSION` aligned with the platform Astronomicon epoch (`0909026.M3`).

## Verification

```bash
bash -n bin/whisper-ctl recipes/yt-transcribe recipes/transcribe lib/*.bash
shellcheck -x bin/whisper-ctl recipes/yt-transcribe recipes/transcribe
mandoc -Tlint -Wwarning man/man1/*.1 man/man8/*.8
python3 -m py_compile bin/diarize
bats tests/ztranscribe.bats
bin/ztranscribe --help
bin/ztranscribe doctor --json
bin/ztranscribe-diagrams check
```

## Backlog

Tasks are tracked via `Backlog.md` (`backlog` CLI) in `backlog/config.yml` (task prefix `ZT`). Never create a literal `Backlog.md` file.

<!-- groma:start -->
## Groma

This project uses Groma. Before you scan, inspect, or curate architecture, or change files for a Backlog task, run `groma agent-instructions` and read the guide it names for that job. When it reports a first scan, ask the user whether they want you to curate the architecture. Do not edit Groma-owned architecture files directly.
<!-- groma:end -->
