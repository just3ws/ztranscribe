#!/usr/bin/env bats
# tests/ztranscribe.bats — Contract tests for standalone ztranscribe repository.

setup() {
  export ZTRANSCRIBE_ROOT
  ZTRANSCRIBE_ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
}

@test "ztranscribe --help exits 0 and prints usage" {
  run "$ZTRANSCRIBE_ROOT/bin/ztranscribe" --help
  [ "$status" -eq 0 ]
  [[ "$output" == *"Usage: ztranscribe"* ]]
  [[ "$output" == *"--from-wav"* ]]
}

@test "whisper-ctl --help exits 0 and prints commands" {
  run "$ZTRANSCRIBE_ROOT/bin/whisper-ctl" --help
  [ "$status" -eq 0 ]
  [[ "$output" == *"Usage: whisper-ctl <command>"* ]]
  [[ "$output" == *"model-download"* ]]
}

@test "whisper-ctl config resolves standard and max-accuracy profiles from standalone etc/ai-models.yaml" {
  run "$ZTRANSCRIBE_ROOT/bin/whisper-ctl" config
  [ "$status" -eq 0 ]
  [[ "$output" == *'"model_file": "ggml-large-v3-turbo.bin"'* ]]

  run env ZDOTS_WHISPER_PROFILE=max-accuracy "$ZTRANSCRIBE_ROOT/bin/whisper-ctl" config
  [ "$status" -eq 0 ]
  [[ "$output" == *'"model_file": "ggml-large-v3.bin"'* ]]
}

@test "diarize --help exits 0" {
  command -v uv >/dev/null 2>&1 || skip "uv not installed"
  run "$ZTRANSCRIBE_ROOT/bin/diarize" --help
  [ "$status" -eq 0 ]
  [[ "$output" == *"Diarize audio"* ]]
}

@test "transcribe recipe reports a missing AI backend argument" {
  run "$ZTRANSCRIBE_ROOT/recipes/transcribe" --ai-backend
  [ "$status" -eq 1 ]
  [[ "$output" == *"--ai-backend requires local, apfel, or gateway"* ]]
}

@test "YouTube recipe reports a missing AI backend argument" {
  run "$ZTRANSCRIBE_ROOT/recipes/yt-transcribe" --ai-backend
  [ "$status" -eq 1 ]
  [[ "$output" == *"--ai-backend requires local, apfel, or gateway"* ]]
}

@test "summary recipe requires public-content confirmation for gateway" {
  run "$ZTRANSCRIBE_ROOT/recipes/transcribe" --ai-backend gateway recording.wav
  [ "$status" -eq 1 ]
  [[ "$output" == *"gateway summaries require --public-content confirmation"* ]]
}

@test "YouTube summaries require public-content confirmation for gateway" {
  run "$ZTRANSCRIBE_ROOT/recipes/yt-transcribe" --summarize --ai-backend gateway https://example.invalid/video
  [ "$status" -eq 1 ]
  [[ "$output" == *"gateway summaries require --public-content confirmation"* ]]
}

@test "YouTube summaries reject an unknown backend before downloading" {
  run "$ZTRANSCRIBE_ROOT/recipes/yt-transcribe" --summarize --ai-backend unknown https://example.invalid/video
  [ "$status" -eq 1 ]
  [[ "$output" == *"unknown --ai-backend: unknown"* ]]
}

@test "summary recipe reports a missing ai-query adapter before transcription" {
  run env ZTRANSCRIBE_AI_QUERY=/missing/ai-query "$ZTRANSCRIBE_ROOT/recipes/transcribe" recording.wav
  [ "$status" -eq 1 ]
  [[ "$output" == *"summary requires an executable ai-query adapter"* ]]
}

@test "ztranscribe_trace_run preserves stdout and exit code when untraced" {
  run bash -c '
    unset ZDOTS_TRACE_ID TRACEPARENT
    source "$1/lib/trace.bash"
    out=$(ztranscribe_trace_run "test.ok" "k=v" -- printf "hello")
    [[ "$out" == "hello" ]]
    set +e
    ztranscribe_trace_run "test.fail" "k=v" -- bash -c "exit 7"
    rc=$?
    exit "$rc"
  ' _ "$ZTRANSCRIBE_ROOT"
  [ "$status" -eq 7 ]
}

@test "ztranscribe_trace_emit_span attaches panoramic.* attributes onto OTLP span payload" {
  local tmpdir
  tmpdir="$(mktemp -d)"
  run bash -c '
    set -euo pipefail
    source "$1/lib/trace.bash"
    curl() {
      while [[ $# -gt 0 ]]; do
        if [[ "$1" == "-d" ]]; then
          printf "%s\n" "$2" > "$2_unused" 2>/dev/null || true
          cat <<< "$2" > "'"$tmpdir"'/otlp.json"
          return 0
        fi
        shift
      done
    }
    export ZDOTS_TRACE_ID="4bf92f3577b34da6a3ce929d0e0e4736"
    export PANORAMIC_JOURNEY_ID="j-zt-1"
    export PANORAMIC_RUN_ID="r-zt-1"
    export PANORAMIC_COHORT="operational"
    ztranscribe_trace_emit_span "ztranscribe.test" 1000 2000 "exit_code=0"
  ' _ "$ZTRANSCRIBE_ROOT"
  [ "$status" -eq 0 ]
  run jq -r '.resourceSpans[0].scopeSpans[0].spans[0].attributes | map({(.key): .value.stringValue}) | add | ."panoramic.journey.id" + ":" + ."panoramic.cohort"' "$tmpdir/otlp.json"
  [ "$output" = "j-zt-1:operational" ]
  rm -rf "$tmpdir"
}

@test "ztranscribe_require_positive_int rejects zero and non-numeric values" {
  run bash -c '
    source "$1/lib/runtime.bash"
    ztranscribe_require_positive_int "0" "ZDOTS_WHISPER_THREADS" "test"
  ' _ "$ZTRANSCRIBE_ROOT"
  [ "$status" -eq 2 ]
  [[ "$output" == *"ZDOTS_WHISPER_THREADS must be a positive integer"* ]]

  run bash -c '
    source "$1/lib/runtime.bash"
    ztranscribe_require_positive_int "8" "ZDOTS_WHISPER_THREADS" "test"
  ' _ "$ZTRANSCRIBE_ROOT"
  [ "$status" -eq 0 ]
}

@test "diarize mock mode writes both sidecar and speaker-merged whisper JSON" {
  command -v uv >/dev/null 2>&1 || skip "uv not installed"
  local tmpdir
  tmpdir="$(mktemp -d)"
  cat > "${tmpdir}/sample.json" <<'EOF'
{"transcription": [{"offsets": {"from": 0, "to": 5000}, "text": "hello"}]}
EOF
  run env HUGGINGFACE_TOKEN=mock "$ZTRANSCRIBE_ROOT/bin/diarize" \
    "${tmpdir}/dummy.wav" "${tmpdir}/sample.json" \
    --sidecar "${tmpdir}/diarization.json" \
    --output "${tmpdir}/sample.speaker.json"
  [ "$status" -eq 0 ]
  [[ -f "${tmpdir}/diarization.json" ]]
  [[ -f "${tmpdir}/sample.speaker.json" ]]
  run jq -r '.segments[0].speaker' "${tmpdir}/diarization.json"
  [ "$output" = "SPEAKER_00" ]
  run jq -r '.transcription[0].speaker' "${tmpdir}/sample.speaker.json"
  [ "$output" = "SPEAKER_00" ]

  run uv run --with jsonschema python3 -c '
import json, sys, jsonschema
schema = json.load(open(sys.argv[1]))
data = json.load(open(sys.argv[2]))
jsonschema.Draft202012Validator(schema).validate(data)
' "$ZTRANSCRIBE_ROOT/schemas/diarization-sidecar.schema.json" "${tmpdir}/diarization.json"
  [ "$status" -eq 0 ]

  rm -rf "$tmpdir"
}

@test "diarize passes strict mypy static type checking" {
  command -v uvx >/dev/null 2>&1 || skip "uvx not installed"
  run uvx mypy --strict --ignore-missing-imports "$ZTRANSCRIBE_ROOT/bin/diarize"
  [ "$status" -eq 0 ]
}

@test "ztranscribe doctor --json matches doctor.schema.json and reports unhealthy when models dir is empty" {
  local empty_dir
  empty_dir="$(mktemp -d)"

  run env ZDOTS_WHISPER_MODELS_DIR="$empty_dir" "$ZTRANSCRIBE_ROOT/bin/ztranscribe" doctor --json
  [ "$status" -eq 1 ]
  local payload="$output"

  run jq -r '.schema_version + ":" + .status + ":" + (.profiles.standard.present | tostring) + ":" + (.binaries.diarize.present | tostring)' <<< "$payload"
  [ "$output" = "ztranscribe.doctor.v1:unhealthy:false:true" ]

  if command -v uv >/dev/null 2>&1; then
    run uv run --with jsonschema python3 -c '
import json, sys, jsonschema
schema = json.load(open(sys.argv[1]))
data = json.loads(sys.argv[2])
jsonschema.Draft202012Validator(schema).validate(data)
' "$ZTRANSCRIBE_ROOT/schemas/doctor.schema.json" "$payload"
    [ "$status" -eq 0 ]
  fi

  rm -rf "$empty_dir"
}

@test "diarize mock mode emits panoramic.event.v1 checkpoints when PANORAMIC_SINK is set" {
  command -v uv >/dev/null 2>&1 || skip "uv not installed"
  local tmpdir
  tmpdir="$(mktemp -d)"
  cat > "${tmpdir}/sample.json" <<'EOF'
{"transcription": [{"offsets": {"from": 0, "to": 5000}, "text": "hello"}]}
EOF
  local sink="${tmpdir}/panoramic.jsonl"
  run env \
    HUGGINGFACE_TOKEN=mock \
    PANORAMIC_SINK="$sink" \
    PANORAMIC_JOURNEY_ID="j-zt-001" \
    PANORAMIC_RUN_ID="r-zt-001" \
    "$ZTRANSCRIBE_ROOT/bin/diarize" \
    "${tmpdir}/dummy.wav" "${tmpdir}/sample.json" \
    --sidecar "${tmpdir}/diarization.json" \
    --output "${tmpdir}/sample.speaker.json"
  [ "$status" -eq 0 ]
  [ -s "$sink" ]

  run jq -r -s '[.[] | [.schema_version, .journey_id, .run_id, .workflow_id, .checkpoint_id, .service.name] | join("|")] | join(",")' "$sink"
  [ "$status" -eq 0 ]
  [ "$output" = "panoramic.event.v1|j-zt-001|r-zt-001|ztranscribe.diarize|diarize.sidecar|ztranscribe,panoramic.event.v1|j-zt-001|r-zt-001|ztranscribe.diarize|diarize.merge|ztranscribe" ]
}
