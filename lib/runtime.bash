#!/usr/bin/env bash
# lib/runtime.bash — Shared bootstrap, environment, and precondition guards.
#
# Centralizes cross-cutting runtime concerns shared across bin/whisper-ctl,
# recipes/yt-transcribe, and recipes/transcribe without coupling callers to
# one another's CLI flags or output formats.

[[ -n "${_ZTRANSCRIBE_RUNTIME_LOADED:-}" ]] && return 0
readonly _ZTRANSCRIBE_RUNTIME_LOADED=1

# ztranscribe_resolve_root <script_path>
# Resolve the repository root from any script (following symlinks).
ztranscribe_resolve_root() {
  local script_path="$1"
  local script_dir
  while [[ -L "$script_path" ]]; do
    script_dir="$(cd "$(dirname "$script_path")" && pwd)"
    script_path="$(readlink "$script_path")"
    [[ "$script_path" != /* ]] && script_path="${script_dir}/${script_path}"
  done
  cd "$(dirname "$script_path")/.." && pwd
}

# ztranscribe_prefer_ffmpeg_full
# Prepend keg-only Homebrew ffmpeg-full ahead of core ffmpeg/ffprobe so
# non-login subprocesses and daemons get full codec support.
ztranscribe_prefer_ffmpeg_full() {
  local ff_bin
  for ff_bin in "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/ffmpeg-full/bin" "/usr/local/opt/ffmpeg-full/bin"; do
    if [[ -d "$ff_bin" && ":${PATH:-}:" != *":${ff_bin}:"* ]]; then
      export PATH="${ff_bin}:${PATH:-/usr/bin:/bin}"
      break
    fi
  done
}

# ztranscribe_models_dir
# Single source of truth for the Whisper GGML model cache directory.
ztranscribe_models_dir() {
  printf '%s\n' "${ZDOTS_WHISPER_MODELS_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/whisper-cpp/models}"
}

# ztranscribe_whisper_bin
# Locate the Homebrew-installed whisper-cli binary, or print nothing.
ztranscribe_whisper_bin() {
  local prefix="${HOMEBREW_PREFIX:-/opt/homebrew}"
  if [[ -x "${prefix}/bin/whisper-cli" ]]; then
    printf '%s\n' "${prefix}/bin/whisper-cli"
  fi
}

# ztranscribe_require_positive_int <value> <name> <caller>
# Precondition guard: exits 2 if <value> is not a positive integer.
ztranscribe_require_positive_int() {
  local value="$1" name="$2" caller="$3"
  if [[ ! "$value" =~ ^[1-9][0-9]*$ ]]; then
    printf '%s: error: %s must be a positive integer.\n' "$caller" "$name" >&2
    exit 2
  fi
}
