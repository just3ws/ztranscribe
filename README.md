# ztranscribe

High-performance macOS Apple Silicon audio/video transcription and speaker diarization CLI powered by `whisper.cpp`, `ffmpeg-full`, `yt-dlp`, and `pyannote.audio`.

Core transcription runs as a CLI without a ztranscribe daemon or web server. Optional summaries require a configured AI backend and the supported `ai-query` adapter. The engine can be used directly or integrated with `zdots` and `media-pipeline`.

## Architecture & Binaries

- `bin/ztranscribe` (`recipes/yt-transcribe`) — Full YouTube & local media transcription pipeline (supports `--prep-only` and windowed `--from-wav` chunking, `--json-full` token confidence, `--diarize`, and `--summarize`).
- `bin/whisper-ctl` — `whisper.cpp` installation, HuggingFace model download/SHA256 verification (`standard`, `max-accuracy`, `light`), and direct file transcription.
- `bin/diarize` — Speaker diarization alignment via `pyannote.audio`.
- `recipes/transcribe` — Quick audio-to-summary CLI recipe.

## Plugin Integration

- **zdots (`~/.config/zsh`)**: Discovered automatically via `ZDOTS_ZTRANSCRIBE_ROOT` (defaults to `~/github.com/just3ws/ztranscribe`). When present, `${ZDOTS_ZTRANSCRIBE_ROOT}/bin` is prepended to `PATH` and `tx`/`txs` shell helpers invoke it directly.
- **media-pipeline (`~/github.com/just3ws/media-pipeline`)**: Discovered via `ZTRANSCRIBE_BIN` or `~/github.com/just3ws/ztranscribe/bin/ztranscribe`.

## Usage

```bash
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
