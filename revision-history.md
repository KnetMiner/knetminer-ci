# Revision History

*This file was last reviewed on 2026-12-18.* **Please, keep this note updated.**

## 1.3.1 (unreleased)
* Download page utilities: support for Maven classifiers


## 1.3
* Support for the Spotless Java tool added


## 1.2.1
* Experimental download page utilities

### Bugfixes
* `stage_build()` commits `poetry.lock` changes, if any
* Dangerous `git push --force` removed from the common workflow (`#3f36ad5e`)
* Correct set up for the GHA github token (`#1dca74af9`)
* Bad installation path (`#3d02e9f0`)
* Types in the GH workflows (`#97f576a`)


## 1.2
* `--durations=0` added to pytest command, to show the duration of the slowest tests.


## 1.1
* `oNaiPs/secrets-to-env-action` replaced with script-based forwarding, due to incompatibility with the act tool.
* Some more documentation aded


## 1.0
* Project created, taking `ci-build-v2` files from the [old knetminer-common](https://github.com/Rothamsted/knetminer-common.git).
* `secrets-to-env-action` action introduced, [related documentation](ci-build-v2/secrets-n-variables.md) added.
