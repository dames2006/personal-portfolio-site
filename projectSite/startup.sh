
#!/bin/bash

#
# Portfolio Website
#
# Name: startup.sh
# Author: Damian Labedzki (dames2006)
#
# Description: automated startup script that executes the functions
#	       necessary to deploy portfolio website.
#


result=$(docker ps -aqf name=projectsite-full-stack)

if [[ -n "$result" ]]; then

	echo "WARNING: Container is already running. Would you like to re-deploy container? [y/n]"

	read response

	if [[ "$response" == "y" || "$response" == "Y" ]]; then

		echo ---- SHUTTING DOWN CURRENT CONTAINER ----

		docker compose down

		echo ---- SHUTDOWN COMPLETE ----

	else
		echo ---- OPERATION CANCELLED ----
		exit

	fi
fi

# Message for starting up and deploying website
echo ------ STARTING UP PORTFOLIO SITE ------

# Execute compose file for deploying website
docker compose up --build -d


# Message for startup completion
echo ------ STARTUP COMPLETE ------
