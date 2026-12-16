#!/bin/bash

# Portfolio website
#
# Name: start.sh
# Author: Damian Labedzki (dames2006)
#
# Description: Script for deploying test environment container
#

# Checks if there is already a container deployed
result=$(docker ps -aqf name=test-env-web-1)


#If there is a test-env container already deployed, cancel deployment operation.
if [[ -n "$result" ]]; then
	echo ERROR: Container is already running. Canceling deployment operation.

	exit
fi


# Starting deployment message
echo ---- DEPLOYING TEST ENVIRONMENT ----

# Command to execute for deploying test-environment container
docker compose up --build -d

# Success message
echo ---- DEPLOYMENT COMPLETE ----
