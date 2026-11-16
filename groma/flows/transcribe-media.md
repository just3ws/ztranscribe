---
type: Groma Flow
title: Transcribe media
groma:
  id: transcribe-media
---

Operator submits a URL or local media file to ztranscribe CLI, which downloads audio if needed, normalizes to 16 kHz mono WAV, runs Metal-accelerated Whisper inference, and optionally summarizes the transcript.

## Steps

| From | To | Action |
| --- | --- | --- |
| [Operator](../actors/operator.md) | [ztranscribe CLI](../systems/ztranscribe/containers/ztranscribe-cli/container.md) | Submit URL or local media file |
| [ztranscribe CLI](../systems/ztranscribe/containers/ztranscribe-cli/container.md) | [yt-dlp](../externals/yt-dlp.md) | Download audio and metadata |
| [ztranscribe CLI](../systems/ztranscribe/containers/ztranscribe-cli/container.md) | [ffmpeg](../externals/ffmpeg.md) | Normalize audio to 16 kHz mono WAV |
| [ztranscribe CLI](../systems/ztranscribe/containers/ztranscribe-cli/container.md) | [whisper.cpp](../externals/whisper-cpp.md) | Run Whisper inference on Metal GPU |
| [ztranscribe CLI](../systems/ztranscribe/containers/ztranscribe-cli/container.md) | [ai-query](../externals/ai-query.md) | Summarize transcript (optional) |
