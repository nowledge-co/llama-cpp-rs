#!/usr/bin/env bash
set -euo pipefail

export CARGO_BUILD_JOBS="${CARGO_BUILD_JOBS:-2}"
rustup toolchain install 1.98.1 --profile minimal --component rustfmt
cargo +1.98.1 fmt --check
cargo +1.98.1 test --features sampler
