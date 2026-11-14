# ztranscribe

High-performance macOS Apple Silicon audio/video transcription and speaker diarization CLI powered by `whisper.cpp`, `ffmpeg-full`, `yt-dlp`, and `pyannote.audio`.

`ztranscribe` operates as a pure CLI pipeline with **zero network ports, zero daemons, and zero web server requirements** — designed for standalone execution as well as seamless plugin integration with `zdots` and `media-pipeline`.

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
```
