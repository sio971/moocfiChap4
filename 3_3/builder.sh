#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

set -eu

DOCKERHUB_USER="chrisbb971"
DOCKERHUB_TOKEN="dckr_pat_IAzz-Taw0H44SJsK6Yktqwn_xN0"
git="https://github.com/"
docker="https://hub.docker.com/repositories/"
REPO_URL="$git${1:?Usage: $0 <repo_url> <image> }"
IMAGE="${2:?Usage: $0 <repo_url> <image> }"
IMAGE_URL="$docker$IMAGE"
echo $IMAGE_URL

WORKDIR=$(mktemp -d)
echo $WORKDIR

echo "==> Clonage de $REPO_URL "
git clone --depth 1  "$REPO_URL" "$WORKDIR/src"

trap 'rm -rf "$WORKDIR"' EXIT


if [ ! -f "$WORKDIR/src/Dockerfile" ]; then
  echo "Erreur : aucun Dockerfile à la racine du repository." >&2
  exit 1
fi

echo "==> Connexion à Docker Hub"
echo "${DOCKERHUB_TOKEN:?DOCKERHUB_TOKEN non défini}" | \
  docker login -u "${DOCKERHUB_USER:?DOCKERHUB_USER non défini}" --password-stdin

echo "==> Build de $IMAGE"
 docker build -t "$IMAGE" "$WORKDIR/src"

echo "==> Push vers Docker Hub"

 docker push "$IMAGE" 

echo "Terminé : $IMAGE publiée."
