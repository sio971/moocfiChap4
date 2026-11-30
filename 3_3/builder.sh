#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

set -eu


git="https://github.com/"

REPO_URL="$git${1:?Usage: $0 <repo_url> <image> }"
IMAGE="${2:?Usage: $0 <repo_url> <image> }"

WORKDIR=$(mktemp -d)

echo "==> Clonage de $REPO_URL "
git clone --depth 1  "$REPO_URL" "$WORKDIR/src"

trap 'rm -rf "$WORKDIR"' EXIT


if [ ! -f "$WORKDIR/src/Dockerfile" ]; then
  echo "Erreur : aucun Dockerfile à la racine du repository." >&2
  exit 1
fi


echo "==> Build de $IMAGE"
 docker build -t "$IMAGE" "$WORKDIR/src"

echo "==> Push vers Docker Hub"

 docker push "$IMAGE" 

echo "Terminé : $IMAGE publiée."
