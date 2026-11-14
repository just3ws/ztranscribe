---
id: ZT-001
title: >-
  Add static type-checking gate (pyright/mypy) and JSONSchema contract test for
  diarize.py JSONL output
status: To Do
assignee: []
created_date: '2026-11-14T22:48:00Z'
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
- [ ] #1 Static type check passes on diarize.py
- [ ] #2 Automated test verifies JSONL output schema matches downstream RBS contracts
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 All acceptance criteria checked with evidence (command output, file path, or test result)
- [ ] #2 bats tests/ztranscribe.bats passes with output captured in task notes or commit message
- [ ] #3 All related changes committed — git status clean for files touched by this task
<!-- DOD:END -->
