---
type: C4 System
title: media-pipeline
description: Downstream media ingestion consumer
status: stable
groma:
  id: media-pipeline
  technology: CLI integration
---

Invokes ztranscribe (--prep-only, --from-wav) and diarize (--sidecar) to ingest, chunk, transcribe, and diarize media.

## Relationships

| Source | Target | Description | Technology |
| --- | --- | --- | --- |
| [media-pipeline](media-pipeline.md) | [ztranscribe-cli](../systems/ztranscribe/containers/ztranscribe-cli/container.md) | Prepares and transcribes windows | CLI |
| [media-pipeline](media-pipeline.md) | [diarize](../systems/ztranscribe/containers/diarize/container.md) | Generates speaker sidecars | CLI |
