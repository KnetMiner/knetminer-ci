# Revision History

*This file was last reviewed on 2026-12-01.* **Please, keep this note updated.**

## 1.2.2 (unreleased)


## 1.2.1
* Fix: `stage_build()` commits `poetry.lock` changes, if any


## 1.2
* `--durations=0` added to pytest command, to show the duration of the slowest tests.


## 1.1
* `oNaiPs/secrets-to-env-action` replaced with script-based forwarding, due to incompatibility with the act tool.
* Some more documentation aded


## 1.0
* Project created, taking `ci-build-v2` files from the [old knetminer-common](https://github.com/Rothamsted/knetminer-common.git).
* `secrets-to-env-action` action introduced, [related documentation](ci-build-v2/secrets-n-variables.md) added.
