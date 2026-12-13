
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


# Message for starting up and deploying website
echo ------ STARTING UP PORTFOLIO SITE ------

# Execute compose file for deploying website
docker compose up --build -d


# Message for startup completion
echo ------ STARTUP COMPLETE ------
