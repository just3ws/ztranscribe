---
type: Groma Flow
title: Download Whisper model
groma:
  id: download-whisper-model
---

Operator invokes whisper-ctl to download the active GGML model from HuggingFace and verify its SHA256 checksum.

## Steps

| From | To | Action |
| --- | --- | --- |
| [Operator](../actors/operator.md) | [whisper-ctl](../systems/ztranscribe/containers/whisper-ctl/container.md) | Request model download for active profile |
| [whisper-ctl](../systems/ztranscribe/containers/whisper-ctl/container.md) | [HuggingFace](../externals/huggingface.md) | Fetch GGML model and verify SHA256 |
