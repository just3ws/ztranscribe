# Graph Report - ztranscribe  (2026-11-15)

## Corpus Check
- 81 files · ~38,341 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 434 nodes · 448 edges · 47 communities (32 shown, 11 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 2 edges (avg confidence: 0.5)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `965ac908`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- During the session
- setup-matt-pocock-skills/SKILL.md
- Triage
- What You Must Do When Invoked
- tdd/SKILL.md
- whisper-ctl
- Process
- svc-health.bash
- HTML Report Format
- Process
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
- zt-001 - Add-static-type-checking-gate-pyright-mypy-and-JSONSchema-contract-test-for-diarize.py-JSONL-output.md

## God Nodes (most connected - your core abstractions)
1. `What You Must Do When Invoked` - 12 edges
2. `zdots_meta_resolve_yaml()` - 10 edges
3. `/graphify` - 10 edges
4. `Triage` - 9 edges
5. `graphify reference: extra exports and benchmark` - 8 edges
6. `HTML Report Format` - 8 edges
7. `Process` - 8 edges
8. `Writing Skills` - 8 edges
9. `Diagnose` - 7 edges
10. `During the session` - 7 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Import Cycles
- None detected.

## Communities (47 total, 11 thin omitted)

### Community 0 - "During the session"
Cohesion: 0.06
Nodes (29): ADR Format, Numbering, Optional sections, Template, What qualifies, When to offer an ADR, CONTEXT.md Format, Rules (+21 more)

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

### Community 5 - "whisper-ctl"
Cohesion: 0.19
Nodes (15): whisper-ctl script, _binary(), cmd_download(), cmd_install(), cmd_transcribe(), usage(), cli-help.bash script, zdots_cli_wants_help_strict() (+7 more)

### Community 6 - "Process"
Cohesion: 0.07
Nodes (28): 1. State the question, 2. Pick the language, 3. Isolate the logic in a portable module, 4. Build the smallest TUI that exposes the state, 5. Make it runnable in one command, 6. Hand it over, 7. Capture the answer, Anti-patterns (+20 more)

### Community 7 - "svc-health.bash"
Cohesion: 0.18
Nodes (13): svc-health.bash script, _svc_die(), _SVC_HEALTH_LOADED, _svc_log(), _svc_ok(), _svc_warn(), zdots_svc_emit_span(), zdots_svc_health_check_url() (+5 more)

### Community 8 - "HTML Report Format"
Cohesion: 0.15
Nodes (13): Call-graph collapse, Candidate card, Cross-section (good for layered shallowness), Diagram patterns, Hand-built boxes-and-arrows (when Mermaid's layout fights you), Header, HTML Report Format, Mass diagram (good for "interface as wide as implementation") (+5 more)

### Community 9 - "Process"
Cohesion: 0.33
Nodes (6): 1. Explore, 2. Present candidates as an HTML report, 3. Grilling loop, Glossary, Improve Codebase Architecture, Process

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

### Community 48 - "zt-001 - Add-static-type-checking-gate-pyright-mypy-and-JSONSchema-contract-test-for-diarize.py-JSONL-output.md"
Cohesion: 0.50
Nodes (3): Acceptance Criteria, Definition of Done, Description

## Knowledge Gaps
- **236 isolated node(s):** `cli-help.bash script`, `model-store.bash script`, `svc-health.bash script`, `_SVC_HEALTH_LOADED`, `ytdlp.bash script` (+231 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 276 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **11 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `HTML Report Format` connect `HTML Report Format` to `During the session`?**
  _High betweenness centrality (0.007) - this node is a cross-community bridge._
- **Why does `Deepening` connect `Dependency categories` to `During the session`?**
  _High betweenness centrality (0.004) - this node is a cross-community bridge._
- **What connects `cli-help.bash script`, `model-store.bash script`, `svc-health.bash script` to the rest of the system?**
  _236 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `During the session` be split into smaller, more focused modules?**
  _Cohesion score 0.06006006006006006 - nodes in this community are weakly interconnected._
- **Should `setup-matt-pocock-skills/SKILL.md` be split into smaller, more focused modules?**
  _Cohesion score 0.06451612903225806 - nodes in this community are weakly interconnected._
- **Should `Triage` be split into smaller, more focused modules?**
  _Cohesion score 0.06451612903225806 - nodes in this community are weakly interconnected._
- **Should `What You Must Do When Invoked` be split into smaller, more focused modules?**
  _Cohesion score 0.08 - nodes in this community are weakly interconnected._