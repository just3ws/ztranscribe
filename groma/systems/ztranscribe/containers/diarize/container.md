---
type: C4 Container
title: diarize
description: Speaker diarization CLI
status: draft
groma:
  id: diarize
  parent: ztranscribe
  technology: Python / PyTorch MPS / pyannote.audio
---

Runs pyannote/speaker-diarization-3.1 on Apple MPS GPU (with CPU/CUDA fallback) to merge speaker labels onto Whisper JSON or emit standalone diarization.json sidecars.

## Relationships

| Source | Target | Description | Technology |
| --- | --- | --- | --- |
| [diarize](container.md) | [huggingface](../../../../externals/huggingface.md) | Fetches pyannote 3.1 weights | HTTPS / HF_TOKEN |
