#!/usr/bin/env bash

# As said in the README, for now we just deal with releasing and a few tests.
#

set -eE -o pipefail

. "./ci-build-v2/_common.sh"

# Installs additional requirements.
#
function stage_build_setup_local
{
	stage_build_setup
	# Used by the download page utils
	sudo apt-get install libxml2-utils
}


function stage_build
{
	cd "$PROJECT_HOME/ci-build-v2/java-maven/download-page-utils/tests"
	for test_script in test-*.sh; do
		./"$test_script"
	done
}

main
