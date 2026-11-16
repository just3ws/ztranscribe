---
type: C4 Actor
title: Operator
description: Terminal user or zdots shell operator
status: stable
groma:
  id: operator
---

Invokes ztranscribe, whisper-ctl, and diarize from the terminal or via zdots shell helpers (tx/txs) to download models, transcribe local or remote media, and generate speaker labels or summaries.

## Relationships

| Source | Target | Description | Technology |
| --- | --- | --- | --- |
| [operator](operator.md) | [ztranscribe-cli](../systems/ztranscribe/containers/ztranscribe-cli/container.md) | Transcribes media | CLI |
| [operator](operator.md) | [whisper-ctl](../systems/ztranscribe/containers/whisper-ctl/container.md) | Manages Whisper models | CLI |
| [operator](operator.md) | [diarize](../systems/ztranscribe/containers/diarize/container.md) | Runs speaker diarization | CLI |
