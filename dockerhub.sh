#!/bin/bash

echo "------------------------------------"
echo "Building image hesusruiz/sqlite3-rsync-alpine:3.51.2..."
echo "------------------------------------"
docker build -t hesusruiz/sqlite3-rsync-alpine:3.51.2 .

if [ $? -ne 0 ]; then
    echo "Docker build failed. Aborting."
    exit 1
fi

echo "------------------------------------"
echo "Pushing image to Docker Hub..."
echo "------------------------------------"
docker push hesusruiz/sqlite3-rsync-alpine:3.51.2

if [ $? -ne 0 ]; then
    echo "Docker push failed."
    exit 1
fi

echo "------------------------------------"
echo "Successfully pushed hesusruiz/sqlite3-rsync-alpine:3.51.2 to Docker Hub."
echo "------------------------------------"