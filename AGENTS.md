# CI ownership

The Nowledge Linux check runs on GitHub-hosted Ubuntu via
`.github/workflows/ci.yml`. The complete migrated check command is
`bash scripts/ci.sh`: install Rust 1.98.1 with rustfmt, check formatting and run
the sampler-feature tests. Native Linux dependencies include CMake, OpenSSL,
pkg-config and libclang. The workflow supplies the platform library path.

Keep CI commands in this repository. Prow must not execute this public
repository's checks. Preserve the separate existing feature/platform matrix
and release workflows; this check does not publish packages.

Before pushing CI changes, check shell and workflow syntax and verify the
entrypoint propagates failures. Record any platform-specific validation that
was not executed locally. Never introduce GCP credentials or private runners
into this public check.
