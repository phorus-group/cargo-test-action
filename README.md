# cargo-test-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that runs the tests of a Cargo workspace on a macOS runner and writes the counts to
the step summary.

---

## Table of contents

- [Usage](#usage)
- [Inputs](#inputs)
- [Building and contributing](#building-and-contributing)

---

## Usage

```yaml
- uses: phorus-group/cargo-test-action@main
  with:
    working-directory: rust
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

Run the tests with `tests/run.sh`.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
