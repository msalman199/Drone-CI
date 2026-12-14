#!/bin/bash

# Configuration
DRONE_SERVER="http://localhost:8080"
REPO_OWNER="msalman199"
REPO_NAME="drone-ci-test"

echo "Triggering manual build for $REPO_OWNER/$REPO_NAME"

# Note: You'll need to get your API token from Drone web interface
# Go to User Settings > Tokens to generate one
echo "Please generate an API token from Drone web interface and update this script"
