---
type: C4 Container
title: ztranscribe CLI
description: Media download, 16 kHz normalization, and transcription pipeline
status: draft
groma:
  id: ztranscribe-cli
  parent: ztranscribe
  technology: Bash
---

Entrypoint (bin/ztranscribe -> recipes/yt-transcribe, plus recipes/transcribe) that acquires audio via yt-dlp or local files, normalizes to 16 kHz mono WAV via ffmpeg, runs whisper-cli (supporting --prep-only and --from-wav windowing), and optionally invokes diarize and ai-query.

## Relationships

| Source | Target | Description | Technology |
| --- | --- | --- | --- |
| [ztranscribe-cli](container.md) | [yt-dlp](../../../../externals/yt-dlp.md) | Downloads audio and metadata | CLI |
| [ztranscribe-cli](container.md) | [ffmpeg](../../../../externals/ffmpeg.md) | Normalizes to 16 kHz WAV | CLI |
| [ztranscribe-cli](container.md) | [whisper-cpp](../../../../externals/whisper-cpp.md) | Runs Whisper inference | CLI |
| [ztranscribe-cli](container.md) | [ai-query](../../../../externals/ai-query.md) | Summarizes transcripts | CLI / stdin |
