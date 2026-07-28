# Security Policy

## Supported packages

| Package | Security support |
| --- | --- |
| `openjdk-valhalla@27` | Best-effort packaging and workflow fixes |
| `openjdk-valhalla@28` and `openjdk-valhalla` | Best-effort packaging and workflow fixes |
| `jdk26ea` formula and cask | Frozen compatibility surface |

Valhalla and JDK early-access builds are experimental. They can lag security
fixes available in supported OpenJDK releases and must not be treated as
production JDKs.

## Reporting a vulnerability

Do not publish exploit details, credentials, private paths, or sensitive logs
in a public issue. Use GitHub's private vulnerability-reporting or security
advisory flow when it is available for this repository. Otherwise contact the
repository owner privately and include:

1. Affected formula, workflow, release, or commit.
2. Reproduction steps.
3. Expected impact.
4. A minimal remediation, if known.

Public, non-sensitive defects can be reported through the repository issue
tracker.

## Enforced repository controls

The repository is configured with the following controls:

- The default `GITHUB_TOKEN` permission is read-only and cannot approve pull
  request reviews.
- GitHub Actions references must use immutable full commit SHAs.
- Pull-request validation has only `contents: read`; checkout credentials are
  not persisted.
- The required `Validation Status` check is bound to the GitHub Actions app and
  must run against an up-to-date branch.
- `main` requires one approving review, dismissal of stale reviews, approval
  after the latest push, conversation resolution, and administrator
  enforcement.
- Force pushes and branch deletion are disabled.
- Release immutability prevents a published tag or asset from being replaced.

This repository currently has one collaborator. A second trusted collaborator
must be added before a protected pull request can receive the required
non-author approval.

## Bottle supply-chain controls

The bottle workflow:

1. Can be dispatched only from `main` for one of the enumerated versioned
   formulae.
2. Builds external OpenJDK source with only `contents: read` and without a
   persisted Git credential.
3. Uses a release tag containing both the formula version and formula commit.
4. Generates artifacts in a dedicated directory.
5. Requires exactly one bottle archive and one Homebrew bottle JSON document.
6. Validates the formula name, version, tap path, source revision, release root
   URL, platform tag, local and remote filenames, and SHA-256 checksum.
7. Revalidates the downloaded workflow artifact before granting a release step
   access to a write token.
8. Refuses to replace an existing release or asset.
9. Opens a pull request for the Homebrew-generated bottle block.

Normal pull-request validation does not build OpenJDK.

## Source and dependency controls

- Formula source archives and boot JDK resources use immutable URLs and
  SHA-256 checksums.
- Legacy binary updates validate the expected download host, checksum format,
  and downloaded file before opening a pull request.
- Formula and cask changes run Ruby syntax checks, Homebrew style/audit checks,
  and compatibility tests.
- Workflow YAML runs actionlint, ShellCheck, and executable security-contract
  tests locally before publication.

## Known limitations

- OpenJDK EA artifacts do not currently provide a project-specific signing
  chain consumed by these formulae.
- Source archive and checksum availability ultimately depend on upstream
  GitHub and OpenJDK infrastructure.
- A checksum fetched from the same upstream origin as a legacy binary is not
  independent provenance.
- A complete JDK 28 tier-one test run has not been recorded for the current
  pin. The earlier run was interrupted.
- No SLSA provenance claim is made for Artagon bottles.

## User guidance

Inspect the selected installation path before starting:

```bash
brew info Artagon/valhalla/openjdk-valhalla@28
```

After installation:

```bash
java --version
```

Use `--build-from-source` only when a long local build is intended. A normal
install uses a compatible published bottle when one is available.

**Last updated:** 2026-07-28
