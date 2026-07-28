# About Homebrew Valhalla

## Purpose

Homebrew Valhalla packages reviewed snapshots and milestones from OpenJDK
Project Valhalla. It is intentionally narrower than a general OpenJDK tap:
only Valhalla-related releases belong in the canonical package family.

## Release model

Each supported feature line has a versioned formula:

- `openjdk-valhalla@27`
- `openjdk-valhalla@28`

`openjdk-valhalla` is an alias to the current line. Advancing that alias does
not remove older formulae, so users can keep projects on different Valhalla
lines and select them with jEnv.

Every formula pins an immutable upstream commit archive, its SHA-256 checksum,
and a deterministic source timestamp. A bottle is built from that formula.
This keeps the binary and `--build-from-source` paths on the same source,
dependencies, configuration, vendor metadata, and formula revision.

The tap does not invent a feature-line package when OpenJDK has not published a
corresponding Valhalla milestone or when a source pin cannot be verified.

## Current provenance

### JDK 27 milestone

- Upstream binary milestone: `27-jep401ea3+1-1`, published 2026-03-11
- Upstream source tag: `jep401ea3_branched`
- Source commit: `f9799f4c1a35694951413fda0986cdebe49f85d0`
- Commit timestamp: 2026-03-10T10:13:30Z
- Commit archive SHA-256:
  `eb44694f4525aa7e57a6304d4c01f17ffaf78824ec76016e512742b643664367`

### JDK 28 source line

- Upstream branch: `lworld`
- Source commit: `f181286389fad995be1e71de60f30d14eb1c9122`
- Commit timestamp: 2026-07-27T11:53:10Z
- Commit archive SHA-256:
  `d44923f1e68651f85080e53a27afd23fcc3ac23e0022bde7ba1309ca0d5bcf25`

The JDK 27 source tag is the verified branch point for the published EA3
milestone. The Artagon package identifies its exact source commit rather than
claiming byte identity with Oracle's convenience binary.

## Repository migration and compatibility

The intended canonical repository and tap are:

```text
Artagon/homebrew-valhalla
Artagon/valhalla
```

The existing repository and tap are:

```text
Artagon/homebrew-jdk26ea
Artagon/jdk26ea
```

Migration is split into two surfaces:

1. The canonical Valhalla tap owns the versioned Valhalla formulae and bottle
   releases.
2. The legacy tap keeps `Formula/jdk26ea.rb` and `Casks/jdk26ea.rb` available
   with their existing tokens and install locations.

This checkout contains both surfaces while the repository transition is being
prepared. Publishing or renaming GitHub repositories is a separate operation;
local refactoring does not perform that external change.

Backward compatibility means:

- Existing `brew tap Artagon/jdk26ea` commands remain valid.
- Existing `brew install jdk26ea` and `brew install --cask jdk26ea` commands,
  tokens, and installation locations remain valid.
- Existing installations are not moved or relinked.
- No legacy package is silently converted into a Valhalla package.

## Build and bottle policy

The source formulas require Apple Silicon, macOS Sonoma or newer, Xcode 15.4
or newer with the optional Metal toolchain, Autoconf, GNU Make, pkgconf,
Homebrew native libraries, and OpenJDK 26 as the boot JDK.

Source builds cap GNU Make at four jobs. Bottle jobs run only when manually
dispatched. They must build from the formula, run its smoke test, publish the
bottle, and merge Homebrew-generated checksums into the formula before the
bottle is advertised to users.

Normal CI validates syntax, style, aliases, and legacy compatibility without
starting a multi-hour JDK build.

## Support policy

These packages are for experimentation and development. Valhalla early-access
features can change or disappear, builds can be incomplete, and security fixes
can lag supported OpenJDK releases.

When reporting a problem, include the formula token and version,
`java --version`, macOS and Xcode versions, Apple Silicon model and available
memory, whether Homebrew poured a bottle or built from source, and relevant
Homebrew build logs. Do not include credentials, private paths, or unrelated
environment values.
