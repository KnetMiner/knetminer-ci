#!/usr/bin/env bash

# The common stage implementations for projects based on Java and Maven.
# 

set -eE -o pipefail

# A flavour starts with importing the core functions
. ./ci-build-v2/_common.sh


function stage_build_setup
{	
	# When using the ACT utility, this isn't installed by default
	# 
	if [[ "${CI_IS_ACT_TOOL}" == 'true' ]]; then
		printf "== Installing Maven (ACT Mode)\n"
		apt update
		apt install -y maven
	fi
}



function stage_init_release
{
	is_release_mode true || return 0
	 
	printf "== Preparing the release '%s'\n" "${CI_NEW_RELEASE_VER}"
	spotless_cleaning

	printf "== Upgrading Maven version to '%s'\n" "${CI_NEW_RELEASE_VER}"
  mvn versions:set -DnewVersion="${CI_NEW_RELEASE_VER}" -DallowSnapshots=true $MAVEN_ARGS
  # Commit immediately, even if it fails, we will have a chance to give up
  mvn versions:commit $MAVEN_ARGS
}

# Calls Maven with the goal established by get_maven_goal()
# It also uses ci-build-v2/java-maven/maven-settings.xml, which should contain the 
# credentials and coordinates for the deployment repository. See the default version
# of this file for details.
#
function stage_build
{
	maven_goal="$(get_maven_goal true)"
	mvn $maven_goal --settings ci-build-v2/java-maven/maven-settings.xml $MAVEN_BUILD_ARGS
}


# Manages a Maven release by means of the 'versions' Maven plug-in.
function stage_release
{
	is_release_mode || return 0
		
	release_commit_and_tag
		
	printf "== Switching codebase version to ${CI_NEW_SNAPSHOT_VER}\n"
	mvn versions:set -DnewVersion="${CI_NEW_SNAPSHOT_VER}" -DallowSnapshots=true $MAVEN_ARGS
	mvn versions:commit $MAVEN_ARGS

	release_commit_new_snapshot
	# CI_NEEDS_PUSH was already set	by release_commit_and_tag()
}


# Establishes the Maven goal to use in stage_build(), based on is_deploy_mode()
#
function get_maven_goal
{
	# If true, notifies which kind of maven goal the build is going to use
	with_log="${1:-false}"
	
	if is_deploy_mode; then 
		! $with_log || printf "\n\n\tMaven Deployment\n" >&2
		echo deploy
		return 0
	fi
		
	! $with_log \
		|| printf "\n\n\tNot in the main repo, and/or not in the master branch, building only, without deployment\n" >&2
	echo install
}


# Runs the Spotless tool. This requires your POM to have <spotless-maven-plugin> configured,
# else the step does nothing.
# 
function spotless_cleaning
{
	if ! grep -q '<artifactId>spotless-maven-plugin</artifactId>' pom.xml; then
		printf "== No Spotless plug-in in the POM, skipping import cleaning\n"
		return 0
	fi

	mvn spotless:apply $MAVEN_ARGS

	# Commit only if something has actually changed
	if [[ -z "$(git status --porcelain --untracked-files=no)" ]]; then
		printf "|== No changes made by Spotless\n"
		return
	fi

	printf "|== Spotless has changed some files, committing them\n"
	git commit -a -m "qa: apply Spotless cleaning [CI script] ${CI_SKIP_TAG}"
	export CI_NEEDS_PUSH=true
}
