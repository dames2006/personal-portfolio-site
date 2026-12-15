#!/bin/bash

#
# Portfolio website
#
# Name: start.sh
# Author: Damian Labedzki (dames2006)
#
# Description: Script for deploying test environment container
#

# Starting deployment message
echo ---- DEPLOYING TEST ENVIRONMENT ----

# Stores result of docker processes command
result=$(docker ps -aqf name=test-env)

# If there is a test-env container already created, delete container before deploying new one.
if [[ -n "$result" ]]; then
	docker rm -f test-env
fi


# Command to execute for deploying test-environment container
docker run --name test-env -d -p 80:80 test-env:1.0

# Success message
echo ---- DEPLOYMENT COMPLETE ----
