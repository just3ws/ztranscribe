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
