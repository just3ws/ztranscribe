#!/usr/bin/env bash
# lib/doctor.bash — Machine-readable subsystem health and capabilities seam.
#
# Exposes `ztranscribe doctor [--json]` (schema_version: ztranscribe.doctor.v1)
# so downstream consumers (e.g. media-pipeline's ZtranscribeSubsystemHealthService)
# can query ztranscribe's binaries, model directory, and per-profile model
# readiness without hardcoding internal filenames or paths.

[[ -n "${_ZTRANSCRIBE_DOCTOR_LOADED:-}" ]] && return 0
readonly _ZTRANSCRIBE_DOCTOR_LOADED=1

_ztranscribe_doctor_bin_path() {
  local name="$1"
  if [[ "$name" == "whisper-cli" ]]; then
    ztranscribe_whisper_bin
  else
    command -v "$name" 2>/dev/null || true
  fi
}

# ztranscribe_doctor [--json]
# Prints subsystem health as JSON (with --json) or human-readable text.
# Exits 0 if core transcription is ready ("ok" or "degraded"), 1 if "unhealthy".
ztranscribe_doctor() {
  local json_mode=false
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --json) json_mode=true; shift ;;
      -h|--help)
        cat <<EOF
Usage: ztranscribe doctor [--json]

Check ztranscribe binaries, model cache, and Whisper profile readiness.
EOF
        return 0 ;;
      *)
        printf 'ztranscribe doctor: unknown option: %s\n' "$1" >&2
        return 1 ;;
    esac
  done

  local version="unknown"
  if [[ -f "${ZTRANSCRIBE_ROOT}/VERSION" ]]; then
    version=$(tr -d '[:space:]' < "${ZTRANSCRIBE_ROOT}/VERSION")
  fi

  local models_dir
  models_dir="$(ztranscribe_models_dir)"

  local whisper_bin ffmpeg_bin ffprobe_bin ytdlp_bin uv_bin yq_bin jq_bin diarize_bin
  whisper_bin="$(_ztranscribe_doctor_bin_path whisper-cli)"
  ffmpeg_bin="$(_ztranscribe_doctor_bin_path ffmpeg)"
  ffprobe_bin="$(_ztranscribe_doctor_bin_path ffprobe)"
  ytdlp_bin="$(_ztranscribe_doctor_bin_path yt-dlp)"
  uv_bin="$(_ztranscribe_doctor_bin_path uv)"
  yq_bin="$(_ztranscribe_doctor_bin_path yq)"
  jq_bin="$(_ztranscribe_doctor_bin_path jq)"
  diarize_bin=""
  if [[ -x "${ZTRANSCRIBE_ROOT}/bin/diarize" ]]; then
    diarize_bin="${ZTRANSCRIBE_ROOT}/bin/diarize"
  fi

  local models_yaml="${ZTRANSCRIBE_ROOT}/etc/ai-models.yaml"
  local default_profile="standard"
  local profiles_json="{}"
  local default_model_present=false

  if [[ -n "$yq_bin" && -n "$jq_bin" && -f "$models_yaml" ]]; then
    default_profile=$(yq -r '.default_whisper_profile // "standard"' "$models_yaml" 2>/dev/null || echo "standard")
    local raw_profiles
    raw_profiles=$(yq -o json '.whisper_profiles // {}' "$models_yaml" 2>/dev/null || echo "{}")

    local pname mfile mpath present_bool size_gb
    while IFS= read -r pname; do
      [[ -z "$pname" ]] && continue
      mfile=$(printf '%s\n' "$raw_profiles" | jq -r --arg p "$pname" '.[$p].model_file // ""')
      size_gb=$(printf '%s\n' "$raw_profiles" | jq -r --arg p "$pname" '.[$p].size_gb // 0')
      mpath="${models_dir}/${mfile}"
      present_bool=false
      if [[ -n "$mfile" && -f "$mpath" ]]; then
        present_bool=true
      fi
      if [[ "$pname" == "$default_profile" && "$present_bool" == true ]]; then
        default_model_present=true
      fi
      profiles_json=$(printf '%s\n' "$profiles_json" | jq -c \
        --arg p "$pname" \
        --arg mfile "$mfile" \
        --arg mpath "$mpath" \
        --argjson present "$present_bool" \
        --argjson size_gb "$size_gb" \
        '.[$p] = {model_file: $mfile, path: $mpath, present: $present, size_gb: $size_gb}')
    done < <(printf '%s\n' "$raw_profiles" | jq -r 'keys[]')
  fi

  local status="ok"
  if [[ -z "$whisper_bin" || -z "$ffmpeg_bin" || -z "$ffprobe_bin" || "$default_model_present" != true ]]; then
    status="unhealthy"
  elif [[ -z "$ytdlp_bin" || -z "$uv_bin" ]]; then
    status="degraded"
  fi

  if [[ "$json_mode" == true ]]; then
    jq -n \
      --arg schema_version "ztranscribe.doctor.v1" \
      --arg status "$status" \
      --arg version "$version" \
      --arg models_dir "$models_dir" \
      --arg default_profile "$default_profile" \
      --arg whisper_bin "$whisper_bin" \
      --arg ffmpeg_bin "$ffmpeg_bin" \
      --arg ffprobe_bin "$ffprobe_bin" \
      --arg ytdlp_bin "$ytdlp_bin" \
      --arg uv_bin "$uv_bin" \
      --arg yq_bin "$yq_bin" \
      --arg jq_bin "$jq_bin" \
      --arg diarize_bin "$diarize_bin" \
      --argjson profiles "$profiles_json" \
      'def bin_obj($p): {present: ($p | length > 0), path: (if ($p | length > 0) then $p else null end)};
      {
        schema_version: $schema_version,
        status: $status,
        version: $version,
        models_dir: $models_dir,
        default_profile: $default_profile,
        binaries: {
          whisper_cli: bin_obj($whisper_bin),
          ffmpeg: bin_obj($ffmpeg_bin),
          ffprobe: bin_obj($ffprobe_bin),
          yt_dlp: bin_obj($ytdlp_bin),
          uv: bin_obj($uv_bin),
          yq: bin_obj($yq_bin),
          jq: bin_obj($jq_bin),
          diarize: bin_obj($diarize_bin)
        },
        profiles: $profiles
      }'
  else
    printf 'ztranscribe doctor (%s) — status: %s\n' "$version" "$status"
    printf '  models_dir:      %s\n' "$models_dir"
    printf '  default_profile: %s\n' "$default_profile"
    printf '  whisper-cli:     %s\n' "${whisper_bin:-MISSING}"
    printf '  ffmpeg:          %s\n' "${ffmpeg_bin:-MISSING}"
    printf '  ffprobe:         %s\n' "${ffprobe_bin:-MISSING}"
    printf '  yt-dlp:          %s\n' "${ytdlp_bin:-MISSING}"
    printf '  uv:              %s\n' "${uv_bin:-MISSING}"
    printf '  diarize:         %s\n' "${diarize_bin:-MISSING}"
  fi

  [[ "$status" != "unhealthy" ]]
}
