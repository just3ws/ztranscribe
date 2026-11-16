---
type: C4 Container
title: whisper-ctl
description: Whisper model lifecycle and direct transcription CLI
status: draft
groma:
  id: whisper-ctl
  parent: ztranscribe
  technology: Bash / yq
---

Resolves profile configuration from etc/ai-models.yaml via lib/metadata.bash, installs whisper.cpp via Homebrew, downloads and SHA256-verifies GGML models from HuggingFace via lib/model-store.bash, and runs direct single-file transcription via whisper-cli.

## Relationships

| Source | Target | Description | Technology |
| --- | --- | --- | --- |
| [whisper-ctl](container.md) | [huggingface](../../../../externals/huggingface.md) | Downloads and verifies models | HTTPS / curl |
| [whisper-ctl](container.md) | [whisper-cpp](../../../../externals/whisper-cpp.md) | Installs and invokes whisper-cli | Homebrew / CLI |
