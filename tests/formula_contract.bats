#!/usr/bin/env bats

setup() {
  REPO_ROOT="$(cd -- "${BATS_TEST_DIRNAME}/.." && pwd -P)"
}

@test "supported Valhalla source formulae are valid Ruby" {
  local formula

  for formula in \
    "${REPO_ROOT}/Formula/openjdk-valhalla@27.rb" \
    "${REPO_ROOT}/Formula/openjdk-valhalla@28.rb"; do
    run ruby -c "${formula}"

    [ "${status}" -eq 0 ]
    [ "${output}" = "Syntax OK" ]
  done
}

@test "rolling Valhalla token resolves to the current source line" {
  run readlink "${REPO_ROOT}/Aliases/openjdk-valhalla"

  [ "${status}" -eq 0 ]
  [ "${output}" = "../Formula/openjdk-valhalla@28.rb" ]
}

@test "legacy jdk26ea formula and cask remain valid Ruby" {
  run ruby -c "${REPO_ROOT}/Formula/jdk26ea.rb"
  [ "${status}" -eq 0 ]
  [ "${output}" = "Syntax OK" ]

  run ruby -c "${REPO_ROOT}/Casks/jdk26ea.rb"
  [ "${status}" -eq 0 ]
  [ "${output}" = "Syntax OK" ]
}
