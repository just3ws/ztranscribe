---
id: ZT-001
title: >-
  Add static type-checking gate (pyright/mypy) and JSONSchema contract test for
  diarize.py JSONL output
status: Done
assignee: []
created_date: '2026-11-14T22:48:00Z'
updated_date: '2026-11-22T12:42:56Z'
labels:
  - typesafety
  - contracts
dependencies: []
priority: high
ordinal: 1000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Enforce strict static typing on diarize.py and validate its JSONL speaker-turn output against the RBS contract consumed by zdots and media-pipeline.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Static type check passes on diarize.py
- [x] #2 Automated test verifies JSONL output schema matches downstream RBS contracts
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [x] #2 bats tests/ztranscribe.bats passes with output captured in task notes or commit message
- [x] #3 All related changes committed — git status clean for files touched by this task
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Strict mypy gate (uvx mypy --strict --ignore-missing-imports bin/diarize) and JSON Schema Draft 2020-12 contract test (schemas/diarization-sidecar.schema.json) added to tests/ztranscribe.bats and .github/workflows/check.yml. All 14 bats tests pass.
<!-- SECTION:NOTES:END -->
