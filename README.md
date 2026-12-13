# ztranscribe

- **Applies to version:** `0909026.M3`
- **Last verified:** `2026-11-28`
- **Reconfirm by:** `2027-02-26`

High-performance macOS Apple Silicon audio/video transcription and speaker diarization CLI powered by `whisper.cpp`, `ffmpeg-full`, `yt-dlp`, and `pyannote.audio`.

Core transcription runs as a CLI without a ztranscribe daemon or web server. Optional summaries require a configured AI backend and the supported `ai-query` adapter. The engine can be used directly or integrated with `zdots` and `media-pipeline`.

## Architecture & Diagrams

Build-time D2 SVGs (compiled with `bin/ztranscribe-diagrams build` and drift-checked with `bin/ztranscribe-diagrams check`) are indexed in [docs/diagrams/README.md](docs/diagrams/README.md).

![ztranscribe System Context and Platform Seams](docs/diagrams/svg/ztranscribe-architecture.svg)

![ztranscribe Audio/Video Transcription and Diarization Pipeline](docs/diagrams/svg/ztranscribe-pipeline.svg)

### Binaries & Contracts

- `bin/ztranscribe` (`recipes/yt-transcribe`) — Full YouTube & local media transcription pipeline (supports `--prep-only`, windowed `--from-wav` chunking, `--split-on-word` VTT alignment, `--json-full` token confidence, `--diarize`, `--summarize`, and `doctor [--json]`).
- `bin/whisper-ctl` — `whisper.cpp` installation, HuggingFace model download/verification (`standard`, `max-accuracy`, `light`), and direct file transcription.
- `bin/diarize` — Speaker diarization alignment via `pyannote.audio` (`uv`-managed, strict `mypy` gated).
- `bin/ztranscribe-diagrams` — Build-time D2/Graphviz SVG compiler and drift checker (`build` / `check`).
- `recipes/transcribe` — Quick audio-to-summary CLI recipe.
- `schemas/doctor.schema.json` — JSON Schema for the `ztranscribe.doctor.v1` health seam (`ztranscribe doctor --json`).
- `schemas/diarization-sidecar.schema.json` — JSON Schema for `bin/diarize` sidecar output.

## Plugin Integration

- **zdots (`~/.config/zsh`)**: Discovered automatically via `ZDOTS_ZTRANSCRIBE_ROOT` (defaults to `~/github.com/just3ws/ztranscribe`). When present, `${ZDOTS_ZTRANSCRIBE_ROOT}/bin` is prepended to `PATH` and `tx`/`txs` shell helpers invoke it directly.
- **media-pipeline (`~/github.com/just3ws/media-pipeline`)**: Discovered via `ZTRANSCRIBE_BIN` or `~/github.com/just3ws/ztranscribe/bin/ztranscribe`.

## Usage

```bash
# Check environment & model health (ztranscribe.doctor.v1)
ztranscribe doctor --json

# Manage Whisper models
whisper-ctl config
whisper-ctl model-download

# Transcribe a local file or URL
ztranscribe /path/to/recording.mp4 --keep-media
ztranscribe "https://www.youtube.com/watch?v=..." --profile max-accuracy

# Optional summaries use zdots ai-query (override with ZTRANSCRIBE_AI_QUERY)
ztranscribe "https://www.youtube.com/watch?v=..." --summarize --ai-backend apfel
ztranscribe "https://www.youtube.com/watch?v=..." --summarize --ai-backend gateway --public-content
```

The standalone transcription engine does not require zdots. Summary generation
uses zdots' supported `ai-query` adapter by default; set `ZTRANSCRIBE_AI_QUERY`
to another compatible adapter. Gateway summaries fail closed unless
`--public-content` confirms the input is already public. Keep private or
unreleased material on the local or on-device backend.

## Platform Ecosystem & Dependency Direction

`ztranscribe` is the independent transcription and diarization layer in the `just3ws` local-first media system:

```text
zdots (local platform root: LLM, keychain, OTel)
  └─> ztranscribe (independent Apple Silicon STT + diarization CLI)
        ^
        │ invoked via ztranscribe.v1 / ZTRANSCRIBE_BIN
media-pipeline (Rails 8 intake, review cockpit, YouTube publisher)
  ├─> just3ws.github.io (public portfolio, UGtastic archive, transcripts)
  └─> phalanxduel.github.io / Phalanx Duel (game walkthroughs & playlists)
```

- **Zero upstream coupling:** `ztranscribe` has no dependency on Rails, YouTube playlists, or Jekyll. Callers (`zdots`, `media-pipeline`) depend on `ztranscribe`'s CLI and JSON schema contracts (`ztranscribe.doctor.v1`, `ztranscribe.v1`).
- **Backlog & Coordination:** Tracked via `backlog/` (`MrLesk/Backlog.md`) alongside [just3ws/media-pipeline](https://github.com/just3ws/media-pipeline), [just3ws/just3ws.github.io](https://github.com/just3ws/just3ws.github.io), and [phalanxduel/phalanxduel](https://github.com/phalanxduel/phalanxduel).

## Licensing, Sponsorship & Profiles

- **License:** Software and code under **GNU AGPLv3** (`AGPL-3.0-or-later`); documentation, schemas, and diagrams under **CC BY-NC-SA 4.0**. See [LICENSE.md](LICENSE.md).
- **Support & Sponsorship:** [just3ws.com/support](https://www.just3ws.com/support/) · [GitHub Sponsors](https://github.com/sponsors/just3ws) · [Patreon](https://www.patreon.com/c/just3ws) · [Buy Me a Coffee](https://buymeacoffee.com/just3ws)
- **Profiles & Archive:** [Website](https://www.just3ws.com/) · [YouTube (@just3ws-mike)](https://www.youtube.com/@just3ws-mike) · [GitHub](https://github.com/just3ws) · [LinkedIn](https://www.linkedin.com/in/just3ws/)
