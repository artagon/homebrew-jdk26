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

@test "legacy jdk26ea token uses current official JDK 26 artifacts" {
  local formula_contents cask_contents release_root

  formula_contents="$(<"${REPO_ROOT}/Formula/jdk26ea.rb")"
  cask_contents="$(<"${REPO_ROOT}/Casks/jdk26ea.rb")"
  release_root="https://download.java.net/java/GA/jdk26.0.2/818d462d89b645c7a1aad49066c454e5/10/GPL"

  [[ "${formula_contents}" == *'version "26.0.2+10"'* ]]
  [[ "${formula_contents}" == *"${release_root}/openjdk-26.0.2_linux-aarch64_bin.tar.gz"* ]]
  [[ "${formula_contents}" == *"${release_root}/openjdk-26.0.2_linux-x64_bin.tar.gz"* ]]
  [[ "${formula_contents}" == *"${release_root}/openjdk-26.0.2_macos-aarch64_bin.tar.gz"* ]]
  [[ "${formula_contents}" == *"${release_root}/openjdk-26.0.2_macos-x64_bin.tar.gz"* ]]

  [[ "${cask_contents}" == *'version "26.0.2,10"'* ]]
  [[ "${cask_contents}" == *'download.java.net/java/GA/jdk#{version.csv.first}'* ]]
}
