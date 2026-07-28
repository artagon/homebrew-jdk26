# Homebrew Valhalla

Homebrew tap for pinned OpenJDK Project Valhalla builds. It supports
side-by-side versioned JDKs, normal bottle installs, explicit source builds,
and the existing `jdk26ea` package names.

This repository is the migration source for the canonical `Artagon/valhalla`
tap. Until that GitHub repository is published, use a local checkout for the
new tokens. The existing `Artagon/jdk26ea` tap and packages remain compatible.

## Packages

| Token | Source | Purpose |
| --- | --- | --- |
| `openjdk-valhalla` | Alias of `openjdk-valhalla@28` | Current rolling Valhalla line |
| `openjdk-valhalla@27` | OpenJDK tag `jep401ea3_branched` at `f9799f4c1a35` | Source line for the published JEP 401 EA3 milestone |
| `openjdk-valhalla@28` | Valhalla `lworld` commit `f181286389fa` | Reviewed JDK 28 EA source snapshot |
| `jdk26ea` | OpenJDK 26.0.2 GA binaries | Backward-compatible token; not a Valhalla release |

There is no `openjdk-valhalla@26` formula because no verified Project Valhalla
26 milestone is available from the current official release surface. The
legacy `jdk26ea` token is preserved, but it is not relabeled as Valhalla.

The Valhalla formulas currently require Apple Silicon, macOS Sonoma or newer,
and Xcode 15.4 or newer. They are keg-only so multiple versions can coexist.

## Install

For a local checkout:

```bash
brew tap Artagon/valhalla /path/to/homebrew-valhalla
```

After the canonical repository is published:

```bash
brew tap Artagon/valhalla
```

Install the current or a versioned line:

```bash
brew install Artagon/valhalla/openjdk-valhalla
brew install Artagon/valhalla/openjdk-valhalla@27
brew install Artagon/valhalla/openjdk-valhalla@28
```

Homebrew uses a compatible Artagon bottle when the formula contains a
published bottle block. If no compatible bottle exists, it builds from source.
Inspect `brew info` first when an unexpected long build would be a problem.

Force a source build from the same immutable source used for the bottle:

```bash
brew install --build-from-source Artagon/valhalla/openjdk-valhalla@28
```

The source build is capped at four jobs to reduce memory-pressure failures.

## jEnv

Register each installed version by its JDK home:

```bash
jenv add "$(brew --prefix openjdk-valhalla@27)/libexec/openjdk.jdk/Contents/Home"
jenv add "$(brew --prefix openjdk-valhalla@28)/libexec/openjdk.jdk/Contents/Home"
jenv versions
```

Select the alias reported by `jenv add`:

```bash
jenv local <alias>
```

Use `jenv global <alias>` only when Valhalla should be the default for every
jEnv-managed shell.

## Backward compatibility

Existing commands continue to use the legacy formula and cask:

```bash
brew tap Artagon/jdk26ea
brew install jdk26ea
brew install --cask jdk26ea
```

Existing formula installs remain under the Homebrew prefix. Existing cask
installs remain at `/Library/Java/JavaVirtualMachines/jdk-26-ea.jdk`.

The compatibility surface is frozen to the official JDK 26.0.2 GA archives.
The token and cask installation path remain unchanged. New Valhalla users
should use versioned `openjdk-valhalla@N` formulae.

## Bottles

The manually dispatched `Build Valhalla bottle` workflow:

1. Builds the selected formula from its pinned source on an Apple Silicon
   macOS 14 runner with a read-only token and no persisted Git credential.
2. Runs the formula smoke test.
3. Validates the bottle name, formula, version, source revision, release URL,
   and SHA-256 checksum.
4. Creates an immutable GitHub prerelease bound to the formula commit.
5. Opens a pull request with the generated bottle block.

Once that bottle-block pull request is merged, normal `brew install` selects
the bottle and `--build-from-source` selects the source build. Bottle
publication is deliberately manual because an OpenJDK build is expensive.

## Validation

Fast local checks do not build a JDK:

```bash
bats tests/formula_contract.bats
brew style Formula/*.rb Casks/*.rb
```

The existing `scripts/test.sh` also installs and tests the legacy `jdk26ea`
formula and cask. It is not the fast validation command.

The JDK 28 pin passed a direct image build and preview value-object smoke test.
Its full tier-one suite was interrupted. The JDK 27 source formula is pinned
and syntax-validated but has not completed a full source build in this
repository.

For a jEnv-independent current shell:

```bash
export JAVA_HOME="$(brew --prefix openjdk-valhalla@28)/libexec/openjdk.jdk/Contents/Home"
export PATH="$(brew --prefix openjdk-valhalla@28)/bin:${PATH}"
java --version
```

See [ABOUT.md](ABOUT.md) for the release model, repository migration, support
policy, and source provenance.

Project Valhalla builds are early-access software. Features can change or
disappear, and these builds can lag security fixes available in supported JDK
releases. Do not treat them as production JDKs.
