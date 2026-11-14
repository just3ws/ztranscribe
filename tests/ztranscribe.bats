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
  run "$ZTRANSCRIBE_ROOT/bin/diarize" --help
  [ "$status" -eq 0 ]
  [[ "$output" == *"Diarize audio"* ]]
}
