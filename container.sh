#!/usr/bin/env bash
set -e

docker run -d --name nginx-container nginx

docker exec nginx-container ls /usr/share/nginx/html
docker logs nginx-container


docker run -d --name container2 nginx:alpine
