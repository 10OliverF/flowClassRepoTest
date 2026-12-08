#!/usr/bin/env bash
set -e

image_name=flowclass-web
container_name=flowclass-web-test

cleanup() {
  docker rm -f "$container_name" >/dev/null 2>&1 || true
}
trap cleanup EXIT

docker build -t "$image_name" .
docker run -d --name "$container_name" -p 8080:8000 "$image_name"
sleep 2
curl --fail http://localhost:8080
docker rm -f "$container_name"
trap - EXIT