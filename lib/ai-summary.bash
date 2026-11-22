#!/usr/bin/env bash
# lib/ai-summary.bash — Cross-cutting AI summary policy, pre-flight, and adapter invocation.
#
# Centralizes backend selection (local / apfel / gateway), fail-closed privacy
# gating (--public-content for gateway), adapter discovery (ZTRANSCRIBE_AI_QUERY),
# optional health pre-flight, and transcript summarization across all recipes.

[[ -n "${_ZTRANSCRIBE_AI_SUMMARY_LOADED:-}" ]] && return 0
readonly _ZTRANSCRIBE_AI_SUMMARY_LOADED=1

ZTRANSCRIBE_AI_SUMMARY_PROMPT="Clean up this transcript and provide a concise executive summary with action items."
ZTRANSCRIBE_AI_QUERY_BIN=""
ZTRANSCRIBE_AI_HEALTH_URL=""
ZTRANSCRIBE_AI_QUERY_ARGS=()

# ztranscribe_ai_prepare <caller> <backend> <public_content_bool> [check_health_bool]
# Validates backend, enforces fail-closed gateway policy, verifies executable
# ai-query adapter, and optionally checks the backend health endpoint.
# Populates ZTRANSCRIBE_AI_QUERY_BIN, ZTRANSCRIBE_AI_QUERY_ARGS, and
# ZTRANSCRIBE_AI_HEALTH_URL.
ztranscribe_ai_prepare() {
  local caller="$1"
  local backend="$2"
  local public_content="$3"
  local check_health="${4:-false}"

  local zdotdir="${ZDOTDIR:-$HOME/.config/zsh}"
  ZTRANSCRIBE_AI_QUERY_BIN="${ZTRANSCRIBE_AI_QUERY:-${zdotdir}/bin/ai-query}"
  ZTRANSCRIBE_AI_QUERY_ARGS=()
  ZTRANSCRIBE_AI_HEALTH_URL="${ZDOTS_AI_ENDPOINT:-http://127.0.0.1:11500}/health"

  case "$backend" in
    local)
      ;;
    apfel)
      ZTRANSCRIBE_AI_QUERY_ARGS=(--apfel)
      ZTRANSCRIBE_AI_HEALTH_URL="http://127.0.0.1:11434/health"
      ;;
    gateway)
      ZTRANSCRIBE_AI_QUERY_ARGS=(--gateway)
      ZTRANSCRIBE_AI_HEALTH_URL="http://127.0.0.1:${ZDOTS_OMP_GATEWAY_PORT:-11510}/health"
      ;;
    *)
      printf '%s: unknown --ai-backend: %s (expected local, apfel, or gateway)\n' "$caller" "$backend" >&2
      return 1
      ;;
  esac

  if [[ "$backend" == "gateway" && "$public_content" != true ]]; then
    printf '%s: gateway summaries require --public-content confirmation.\n' "$caller" >&2
    return 1
  fi

  if [[ ! -x "$ZTRANSCRIBE_AI_QUERY_BIN" ]]; then
    printf '%s: summary requires an executable ai-query adapter; set ZTRANSCRIBE_AI_QUERY or install zdots.\n' "$caller" >&2
    return 1
  fi

  if [[ "$check_health" == true ]]; then
    if ! curl -sf -m 2 "$ZTRANSCRIBE_AI_HEALTH_URL" >/dev/null 2>&1; then
      printf '%s: AI backend (%s) is not responding at %s.\n' "$caller" "$backend" "$ZTRANSCRIBE_AI_HEALTH_URL" >&2
      return 1
    fi
  fi

  return 0
}

# ztranscribe_ai_summarize <raw_txt_path> [output_file]
# Hydrates transcription context (if zdots-ctx is available) and invokes the
# prepared ai-query adapter. Writes to <output_file> if given, else stdout.
ztranscribe_ai_summarize() {
  local raw_txt="$1"
  local output_file="${2:-}"
  local context
  context=$(zdots-ctx hydrate transcription --json 2>/dev/null || echo "")

  if [[ -n "$output_file" ]]; then
    "$ZTRANSCRIBE_AI_QUERY_BIN" \
      "${ZTRANSCRIBE_AI_QUERY_ARGS[@]+"${ZTRANSCRIBE_AI_QUERY_ARGS[@]}"}" \
      --system "$context" \
      "$ZTRANSCRIBE_AI_SUMMARY_PROMPT" < "$raw_txt" > "$output_file"
  else
    "$ZTRANSCRIBE_AI_QUERY_BIN" \
      "${ZTRANSCRIBE_AI_QUERY_ARGS[@]+"${ZTRANSCRIBE_AI_QUERY_ARGS[@]}"}" \
      --system "$context" \
      "$ZTRANSCRIBE_AI_SUMMARY_PROMPT" < "$raw_txt"
  fi
}
