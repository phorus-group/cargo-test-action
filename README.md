# cargo-test-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that runs the tests of a Cargo workspace on a macOS runner and writes the counts to
the step summary.

---

## Table of contents

- [What this action does](#what-this-action-does)
- [Usage](#usage)
- [Inputs](#inputs)
- [Building and contributing](#building-and-contributing)

---

## What this action does

- Runs `cargo test --no-fail-fast` with the arguments of `cargo-arguments` in `working-directory`.
- Adds the passed, failed and ignored tests of every test binary and writes them with the exit code
  to the step summary.
- With `coverage: true`, installs `cargo-llvm-cov` with Homebrew, runs the tests through
  `cargo llvm-cov --lcov` and sends `lcov.info` to Codecov.
- Fails when a test fails.

## Usage

```yaml
- uses: phorus-group/cargo-test-action@main
  with:
    working-directory: compatdb
    coverage: true
    codecov-token: ${{ secrets.CODECOV_TOKEN }}
```

## Inputs

| Input | Default | What it sets |
|---|---|---|
| `working-directory` | `.` | Directory with the `Cargo.toml` of the workspace |
| `cargo-arguments` | `--locked` | Arguments added to `cargo test` |
| `coverage` | `false` | Measure coverage and send it to Codecov |
| `codecov-token` | | Codecov token |

## Building and contributing

`tests/run.sh` runs the test script on the fixture crate in `tests/fixture`.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
