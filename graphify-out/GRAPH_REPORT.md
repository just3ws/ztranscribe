# Graph Report - ztranscribe  (2026-11-22)

## Corpus Check
- 86 files · ~38,726 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 587 nodes · 591 edges · 58 communities (40 shown, 14 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `e97d4675`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- During the session
- setup-matt-pocock-skills/SKILL.md
- Triage
- What You Must Do When Invoked
- tdd/SKILL.md
- model-store.bash
- Process
- properties
- HTML Report Format
- runtime.bash
- Diagnose
- Process
- metadata.bash
- graphify reference: extra exports and benchmark
- to-prd/SKILL.md
- Writing Skills
- yt-transcribe script
- Dependency categories
- System Cartography & Schema Topology
- /ponytail — Reducing Premature Technical Debt
- AGENTS.md — Core Context for AI Agents
- graphify reference: query, path, explain
- AI Surface & Multi-Agent Integration Guide
- caveman/SKILL.md
- ytdlp.bash
- ztranscribe
- hitl-loop.template.sh
- graphify reference: add a URL and watch a folder
- graphify reference: commit hook and native AGENTS.md integration
- graphify reference: incremental update and cluster-only
- Issue Tracker: Backlog.md CLI (`backlog`) & Groma.md (`groma`)
- graphify reference: GitHub clone and cross-repo merge
- graphify reference: transcribe video and audio
- Domain & Architecture Navigation (`ztranscribe`)
- Triage Labels
- index.md
- transcribe
- extraction-spec.md
- commit-msg
- ztranscribe-cli/container.md
- pre-commit
- pre-push
- trace.bash
- whisper-ctl
- zt-001 - Add-static-type-checking-gate-pyright-mypy-and-JSONSchema-contract-test-for-diarize.py-JSONL-output.md
- ai-summary.bash
- cli-help.bash
- properties
- properties
- properties
- items
- diarization-sidecar.schema.json
- doctor.schema.json
- doctor.bash

## God Nodes (most connected - your core abstractions)
1. `What You Must Do When Invoked` - 12 edges
2. `zdots_meta_resolve_yaml()` - 10 edges
3. `/graphify` - 10 edges
4. `Triage` - 9 edges
5. `required` - 8 edges
6. `required` - 8 edges
7. `required` - 8 edges
8. `graphify reference: extra exports and benchmark` - 8 edges
9. `HTML Report Format` - 8 edges
10. `Process` - 8 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Import Cycles
- None detected.

## Communities (58 total, 14 thin omitted)

### Community 0 - "During the session"
Cohesion: 0.05
Nodes (35): ADR Format, Numbering, Optional sections, Template, What qualifies, When to offer an ADR, CONTEXT.md Format, Rules (+27 more)

### Community 1 - "setup-matt-pocock-skills/SKILL.md"
Cohesion: 0.06
Nodes (25): Before exploring, read these, Domain Docs, File structure, Flag ADR conflicts, Use the glossary's vocabulary, Conventions, Issue tracker: GitHub, When a skill says "fetch the relevant ticket" (+17 more)

### Community 2 - "Triage"
Cohesion: 0.06
Nodes (28): Bad agent brief, Behavioral, not procedural, Complete acceptance criteria, Durability over precision, Examples, Explicit scope boundaries, Good agent brief (bug), Good agent brief (enhancement) (+20 more)

### Community 3 - "What You Must Do When Invoked"
Cohesion: 0.08
Nodes (24): For /graphify add and --watch, For /graphify query, For the commit hook and native AGENTS.md integration, For --update and --cluster-only, /graphify, Honesty Rules, Interpreter guard for subcommands, Part A - Structural extraction for code files (+16 more)

### Community 4 - "tdd/SKILL.md"
Cohesion: 0.09
Nodes (17): Deep Modules, Interface Design for Testability, Designing for Mockability, When to Mock, Refactor Candidates, 1. Planning, 2. Tracer Bullet, 3. Incremental Loop (+9 more)

### Community 5 - "model-store.bash"
Cohesion: 0.57
Nodes (6): model-store.bash script, _model_err(), _model_hf_sha256(), _model_log(), zdots_model_download(), zdots_model_verify()

### Community 6 - "Process"
Cohesion: 0.07
Nodes (28): 1. State the question, 2. Pick the language, 3. Isolate the logic in a portable module, 4. Build the smallest TUI that exposes the state, 5. Make it runnable in one command, 6. Hand it over, 7. Capture the answer, Anti-patterns (+20 more)

### Community 7 - "properties"
Cohesion: 0.08
Nodes (28): model_file, path, present, size_gb, string, additionalProperties, properties, required (+20 more)

### Community 8 - "HTML Report Format"
Cohesion: 0.15
Nodes (13): Call-graph collapse, Candidate card, Cross-section (good for layered shallowness), Diagram patterns, Hand-built boxes-and-arrows (when Mermaid's layout fights you), Header, HTML Report Format, Mass diagram (good for "interface as wide as implementation") (+5 more)

### Community 10 - "Diagnose"
Cohesion: 0.17
Nodes (11): Diagnose, Iterate on the loop itself, Non-deterministic bugs, Phase 1 — Build a feedback loop, Phase 2 — Reproduce, Phase 3 — Hypothesise, Phase 4 — Instrument, Phase 5 — Fix + regression test (+3 more)

### Community 11 - "Process"
Cohesion: 0.17
Nodes (11): 1. Gather context, 2. Explore the codebase (optional), 3. Draft vertical slices, 4. Quiz the user, 5. Publish the issues to the issue tracker, Acceptance criteria, Blocked by, Parent (+3 more)

### Community 12 - "metadata.bash"
Cohesion: 0.36
Nodes (11): metadata.bash script, _has_yq(), _zdots_meta_cache_get(), _zdots_meta_cache_set(), _zdots_meta_cache_var(), _zdots_meta_die(), zdots_meta_dump(), zdots_meta_env() (+3 more)

### Community 13 - "graphify reference: extra exports and benchmark"
Cohesion: 0.22
Nodes (8): graphify reference: extra exports and benchmark, Step 6b - Wiki (only if --wiki flag), Step 7 - Neo4j export (only if --neo4j or --neo4j-push flag), Step 7a - FalkorDB export (only if --falkordb or --falkordb-push flag), Step 7b - SVG export (only if --svg flag), Step 7c - GraphML export (only if --graphml flag), Step 7d - MCP server (only if --mcp flag), Step 8 - Token reduction benchmark (only if total_words > 5000)

### Community 14 - "to-prd/SKILL.md"
Cohesion: 0.22
Nodes (8): Further Notes, Implementation Decisions, Out of Scope, Problem Statement, Process, Solution, Testing Decisions, User Stories

### Community 15 - "Writing Skills"
Cohesion: 0.22
Nodes (8): Description Requirements, Process, Review Checklist, SKILL.md Template, Skill Structure, When to Add Scripts, When to Split Files, Writing Skills

### Community 16 - "yt-transcribe script"
Cohesion: 0.33
Nodes (7): yt-transcribe script, resolve_model(), usage(), ZDOTS_SERVICE_NAME, resolve_model(), usage(), ZDOTS_SERVICE_NAME

### Community 17 - "Dependency categories"
Cohesion: 0.25
Nodes (8): 1. In-process, 2. Local-substitutable, 3. Remote but owned (Ports & Adapters), 4. True external (Mock), Deepening, Dependency categories, Seam discipline, Testing strategy: replace, don't layer

### Community 18 - "System Cartography & Schema Topology"
Cohesion: 0.22
Nodes (8): 1. Core Principles, 2. Standard Workflows by Application, 3. C4 Architecture & AST Graph Integration (`Groma.md` + `graphify`), 4. System Map Documentation, Context Engine (`~/my/context-engine`), Hallway (`~/github.com/just3ws/hallway`), System Cartography & Schema Topology, WWWorkRemote (`~/github.com/wwworkremote/wwworkremote`)

### Community 19 - "/ponytail — Reducing Premature Technical Debt"
Cohesion: 0.29
Nodes (6): 1. When to Use This Skill, 2. The Complexity Razor: 5 Interrogations, 3. The Ponytail Ladder, 4. How to Annotate a Seam, 5. Audit Workflow for Agents, /ponytail — Reducing Premature Technical Debt

### Community 20 - "AGENTS.md — Core Context for AI Agents"
Cohesion: 0.33
Nodes (5): AGENTS.md — Core Context for AI Agents, Backlog, Groma, Non-Negotiable Rules, Verification

### Community 21 - "graphify reference: query, path, explain"
Cohesion: 0.33
Nodes (5): For /graphify explain, For /graphify path, graphify reference: query, path, explain, Step 0 — Constrained query expansion (REQUIRED before traversal), Step 1 — Traversal

### Community 22 - "AI Surface & Multi-Agent Integration Guide"
Cohesion: 0.40
Nodes (4): 1. Environment Posture (Home vs. Work), 2. Per-Agent Integration Requirements, 3. Shared Non-Negotiable Rules, AI Surface & Multi-Agent Integration Guide

### Community 23 - "caveman/SKILL.md"
Cohesion: 0.40
Nodes (4): Auto-Clarity Exception, Examples, Persistence, Rules

### Community 25 - "ztranscribe"
Cohesion: 0.40
Nodes (4): Architecture & Binaries, Plugin Integration, Usage, ztranscribe

### Community 26 - "hitl-loop.template.sh"
Cohesion: 0.83
Nodes (3): capture(), hitl-loop.template.sh script, step()

### Community 27 - "graphify reference: add a URL and watch a folder"
Cohesion: 0.50
Nodes (3): For /graphify add, For --watch, graphify reference: add a URL and watch a folder

### Community 28 - "graphify reference: commit hook and native AGENTS.md integration"
Cohesion: 0.50
Nodes (3): For git commit hook, For native AGENTS.md integration, graphify reference: commit hook and native AGENTS.md integration

### Community 29 - "graphify reference: incremental update and cluster-only"
Cohesion: 0.50
Nodes (3): For --cluster-only, For --update (incremental re-extraction), graphify reference: incremental update and cluster-only

### Community 30 - "Issue Tracker: Backlog.md CLI (`backlog`) & Groma.md (`groma`)"
Cohesion: 0.50
Nodes (3): Creating and Managing Tasks, Issue Tracker: Backlog.md CLI (`backlog`) & Groma.md (`groma`), Linking Tasks to Groma Architecture

### Community 42 - "ztranscribe-cli/container.md"
Cohesion: 0.16
Nodes (7): Relationships, Relationships, Steps, Steps, Relationships, Relationships, Relationships

### Community 45 - "trace.bash"
Cohesion: 0.43
Nodes (7): trace.bash script, ztranscribe_trace_active(), ztranscribe_trace_emit_span(), _ZTRANSCRIBE_TRACE_LOADED, ztranscribe_trace_new_span_id(), ztranscribe_trace_now_ns(), ztranscribe_trace_run()

### Community 46 - "whisper-ctl"
Cohesion: 0.60
Nodes (5): whisper-ctl script, cmd_download(), cmd_install(), cmd_transcribe(), usage()

### Community 48 - "zt-001 - Add-static-type-checking-gate-pyright-mypy-and-JSONSchema-contract-test-for-diarize.py-JSONL-output.md"
Cohesion: 0.40
Nodes (4): Acceptance Criteria, Definition of Done, Description, Implementation Notes

### Community 51 - "properties"
Cohesion: 0.08
Nodes (26): ffmpeg, ffprobe, jq, uv, whisper_cli, yq, yt_dlp, additionalProperties (+18 more)

### Community 52 - "properties"
Cohesion: 0.10
Nodes (21): degraded, ok, unhealthy, minLength, type, minLength, type, type (+13 more)

### Community 53 - "properties"
Cohesion: 0.10
Nodes (21): integer, const, type, minimum, type, minLength, type, format (+13 more)

### Community 54 - "items"
Cohesion: 0.11
Nodes (19): end, speaker, start, minimum, type, additionalProperties, properties, required (+11 more)

### Community 55 - "diarization-sidecar.schema.json"
Cohesion: 0.13
Nodes (14): asr, audio_duration, engine, generated_at, model, num_speakers_hint, segments, additionalProperties (+6 more)

### Community 56 - "doctor.schema.json"
Cohesion: 0.13
Nodes (14): binaries, default_profile, models_dir, profiles, schema_version, status, version, additionalProperties (+6 more)

### Community 57 - "doctor.bash"
Cohesion: 0.50
Nodes (4): doctor.bash script, ztranscribe_doctor(), _ztranscribe_doctor_bin_path(), _ZTRANSCRIBE_DOCTOR_LOADED

## Knowledge Gaps
- **337 isolated node(s):** `ai-summary.bash script`, `_ZTRANSCRIBE_AI_SUMMARY_LOADED`, `cli-help.bash script`, `doctor.bash script`, `_ZTRANSCRIBE_DOCTOR_LOADED` (+332 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 382 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **14 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `properties` connect `properties` to `doctor.schema.json`, `properties`?**
  _High betweenness centrality (0.016) - this node is a cross-community bridge._
- **Why does `binaries` connect `properties` to `properties`?**
  _High betweenness centrality (0.010) - this node is a cross-community bridge._
- **Why does `additionalProperties` connect `properties` to `properties`?**
  _High betweenness centrality (0.008) - this node is a cross-community bridge._
- **What connects `ai-summary.bash script`, `_ZTRANSCRIBE_AI_SUMMARY_LOADED`, `cli-help.bash script` to the rest of the system?**
  _337 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `During the session` be split into smaller, more focused modules?**
  _Cohesion score 0.05094130675526024 - nodes in this community are weakly interconnected._
- **Should `setup-matt-pocock-skills/SKILL.md` be split into smaller, more focused modules?**
  _Cohesion score 0.06451612903225806 - nodes in this community are weakly interconnected._
- **Should `Triage` be split into smaller, more focused modules?**
  _Cohesion score 0.06451612903225806 - nodes in this community are weakly interconnected._