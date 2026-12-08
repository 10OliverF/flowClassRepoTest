#!/usr/bin/env bash
set -e

docker run -d --name nginx-container nginx

docker exec nginx-container ls /usr/share/nginx/html
docker logs nginx-container


docker run -d --name container2 nginx:alpine

# 2 Steps: Stop and remove the containers
docker stop container2
docker rm container2

# 1 Step: Stop and remove in one action.
docker rm -f nginx-container