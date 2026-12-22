#!/usr/bin/env bash
# lib/trace.bash — AOP around-advice for OTLP trace spans.
#
# Provides zero-overhead tracing when neither ZDOTS_TRACE_ID nor TRACEPARENT is
# set, and wraps pipeline stages via ztranscribe_trace_run without scattering
# start/end timing and span-ID boilerplate across business logic.
#
# Usage:
#   source "${ZTRANSCRIBE_ROOT}/lib/trace.bash"
#   ztranscribe_trace_run "ztranscribe.convert_audio" \
#     "video.id=$VIDEO_ID" "local_input=$LOCAL_INPUT" -- \
#     ffmpeg -y -i "$RAW_WAV" -ar 16000 -ac 1 -c:a pcm_s16le "$CONVERTED_WAV"

[[ -n "${_ZTRANSCRIBE_TRACE_LOADED:-}" ]] && return 0
readonly _ZTRANSCRIBE_TRACE_LOADED=1

_ZTRANSCRIBE_TRACEPARENT_RE='^00-([0-9a-fA-F]{32})-([0-9a-fA-F]{16})-[0-9a-fA-F]{2}$'

# ztranscribe_trace_active — returns 0 iff an OTLP trace context is present.
ztranscribe_trace_active() {
  [[ -n "${ZDOTS_TRACE_ID:-}" ]] && return 0
  [[ "${TRACEPARENT:-}" =~ $_ZTRANSCRIBE_TRACEPARENT_RE ]] && return 0
  return 1
}

# ztranscribe_trace_now_ns — current UNIX epoch timestamp in nanoseconds.
ztranscribe_trace_now_ns() {
  python3 -c "import time; print(int(time.time() * 1e9))" 2>/dev/null || date +%s000000000
}

# ztranscribe_trace_new_span_id — generate a random 8-byte (16-char) hex span ID.
ztranscribe_trace_new_span_id() {
  if [[ -n "${ZSH_VERSION:-}" ]]; then
    printf '%04x%04x%04x%04x' "$RANDOM" "$RANDOM" "$RANDOM" "$RANDOM" | head -c 16
  else
    openssl rand -hex 8
  fi
}

# ztranscribe_trace_emit_span <name> <start_ts_nano> <end_ts_nano> [key=value ...]
# Emits a single OTLP trace span to the local collector. Best-effort (never fails).
ztranscribe_trace_emit_span() {
  local name="$1" start_ns="$2" end_ns="$3"
  shift 3

  local otlp_endpoint="${ZDOTS_OTLP_ENDPOINT:-http://127.0.0.1:4318}"
  local tid="${ZDOTS_TRACE_ID:-}"
  local psid="${ZDOTS_PARENT_SPAN_ID:-}"
  if [[ "${TRACEPARENT:-}" =~ $_ZTRANSCRIBE_TRACEPARENT_RE ]]; then
    [[ -z "$tid" ]]  && tid="${BASH_REMATCH[1]}"
    [[ -z "$psid" ]] && psid="${BASH_REMATCH[2]}"
  fi
  [[ -z "$tid" ]] && return 0

  local sid="${ZDOTS_SPAN_ID:-}"
  if [[ -z "$sid" || "$sid" == "$psid" ]]; then
    sid=$(ztranscribe_trace_new_span_id)
  fi
  local svc_name="${ZDOTS_SERVICE_NAME:-ztranscribe}"

  local -a merged_attrs=("$@")
  [[ -n "${PANORAMIC_JOURNEY_ID:-}" ]] && merged_attrs+=("panoramic.journey.id=${PANORAMIC_JOURNEY_ID}")
  [[ -n "${PANORAMIC_RUN_ID:-}" ]] && merged_attrs+=("panoramic.run.id=${PANORAMIC_RUN_ID}")
  [[ -n "${PANORAMIC_CORRELATION_ID:-}" ]] && merged_attrs+=("panoramic.correlation.id=${PANORAMIC_CORRELATION_ID}")
  [[ -n "${PANORAMIC_WORKFLOW_ID:-}" ]] && merged_attrs+=("panoramic.workflow.id=${PANORAMIC_WORKFLOW_ID}")
  [[ -n "${PANORAMIC_FLOW_ID:-}" ]] && merged_attrs+=("panoramic.flow.id=${PANORAMIC_FLOW_ID}")
  [[ -n "${PANORAMIC_COHORT:-}" ]] && merged_attrs+=("panoramic.cohort=${PANORAMIC_COHORT}")

  local attrs_json
  attrs_json=$(jq -cn '$ARGS.positional | map(
    index("=") as $i |
    { key: .[:$i], value: { stringValue: .[($i+1):] } }
  )' --args "${merged_attrs[@]}")

  local status_code=1
  local arg
  for arg in "$@"; do
    if [[ "$arg" == exit_code=* && "$arg" != "exit_code=0" ]]; then
      status_code=2
      break
    fi
  done

  local payload
  payload=$(jq -nc \
    --arg svc "$svc_name" \
    --arg name "$name" \
    --arg tid "$tid" \
    --arg sid "$sid" \
    --arg psid "$psid" \
    --arg start "$start_ns" \
    --arg end "$end_ns" \
    --argjson status_code "$status_code" \
    --argjson attrs "$attrs_json" \
    '{
      resourceSpans: [{
        resource: { attributes: [{ key: "service.name", value: { stringValue: $svc } }] },
        scopeSpans: [{
          spans: [({
            traceId: $tid,
            spanId: $sid,
            name: $name,
            startTimeUnixNano: $start,
            endTimeUnixNano: $end,
            attributes: $attrs,
            status: { code: $status_code }
          } + (if ($psid | length) > 0 then { parentSpanId: $psid } else {} end))]
        }]
      }]
    }')

  curl -s -o /dev/null --connect-timeout 1 --max-time 2 \
    -X POST -H "Content-Type: application/json" \
    -d "$payload" "${otlp_endpoint}/v1/traces" || true
}

# ztranscribe_trace_run <span_name> [key=value ...] -- <cmd> [args...]
# Around-advice: executes <cmd> [args...] and emits an OTLP span if tracing is
# active. Preserves the command's exact stdout, stderr, and exit code.
ztranscribe_trace_run() {
  local span_name="$1"
  shift

  local -a attrs=()
  while [[ $# -gt 0 ]]; do
    if [[ "$1" == "--" ]]; then
      shift
      break
    fi
    attrs+=("$1")
    shift
  done

  if ! ztranscribe_trace_active; then
    "$@"
    return $?
  fi

  local tid="${ZDOTS_TRACE_ID:-}"
  local psid="${ZDOTS_PARENT_SPAN_ID:-}"
  if [[ "${TRACEPARENT:-}" =~ $_ZTRANSCRIBE_TRACEPARENT_RE ]]; then
    [[ -z "$tid" ]]  && tid="${BASH_REMATCH[1]}"
    [[ -z "$psid" ]] && psid="${BASH_REMATCH[2]}"
  fi
  local sid
  sid=$(ztranscribe_trace_new_span_id)

  local start_ns end_ns rc=0
  start_ns=$(ztranscribe_trace_now_ns)
  if [[ -n "$tid" ]]; then
    TRACEPARENT="00-${tid}-${sid}-01" \
    ZDOTS_TRACE_ID="$tid" \
    ZDOTS_PARENT_SPAN_ID="$psid" \
    ZDOTS_SPAN_ID="$sid" \
      "$@" || rc=$?
  else
    "$@" || rc=$?
  fi
  end_ns=$(ztranscribe_trace_now_ns)

  if [[ "$rc" -ne 0 ]]; then
    attrs+=("exit_code=${rc}")
  fi
  ZDOTS_SPAN_ID="$sid" \
    ztranscribe_trace_emit_span "$span_name" "$start_ns" "$end_ns" \
      "${attrs[@]+"${attrs[@]}"}"

  return "$rc"
}
