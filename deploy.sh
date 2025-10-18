#!/bin/bash

# This script automates the build and deployment process for the portfolio website.

# Set variables
IMAGE_NAME="portfolio-website"
CONTAINER_NAME="portfolio-website"
NETWORK_NAME="backstage"



# Build the Docker image
echo "Building Docker image: $IMAGE_NAME..."
docker build -t $IMAGE_NAME .

# Find and stop the running container if it exists
CONTAINER_ID=$(docker ps -q --filter name=$CONTAINER_NAME)
if [ -n "$CONTAINER_ID" ]; then
    echo "Stopping and removing existing container: $CONTAINER_ID"
    docker stop $CONTAINER_ID
    docker rm $CONTAINER_ID
fi

# Run the new container
echo "Starting new container on network '$NETWORK_NAME'..."
docker run -d --name $CONTAINER_NAME --network $NETWORK_NAME $IMAGE_NAME

echo " "
echo "Deployment complete!"