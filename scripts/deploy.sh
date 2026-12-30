#!/bin/bash
# Usage: deploy.sh IDENTITY_CLIENT_ID STORAGE_ACCOUNT CONTAINER ZIP_NAME
set -euo pipefail
CLIENT_ID="$1"; ACCOUNT="$2"; CONTAINER="$3"; ZIP="$4"
BASE=/var/www/parcelpoint
NAME="${ZIP%.zip}"
IFS=- read -r _ VERSION SHA RUN <<< "$NAME"
EXPECTED="{\"version\":\"$VERSION\",\"build\":\"$SHA-$RUN\"}"
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

az login --identity --client-id "$CLIENT_ID" --output none
for f in "$ZIP" "$ZIP.sha256"; do
  az storage blob download --auth-mode login --account-name "$ACCOUNT" \
    --container-name "$CONTAINER" --name "$f" --file "$WORK/$f" --output none
done
(cd "$WORK" && sha256sum -c "$ZIP.sha256")

mkdir -p "$BASE/releases/$NAME"
unzip -oq "$WORK/$ZIP" -d "$BASE/releases/$NAME"
chmod -R a+rX "$BASE/releases/$NAME"

switch_to() {
  ln -sfn "$1" "$BASE/next"
  mv -T "$BASE/next" "$BASE/current"
}

verify() {
  systemctl is-active --quiet nginx &&
  for p in / /health.json /version.json /app.js /parcels.js /styles.css; do
    curl -fsS -o /dev/null "http://127.0.0.1$p" || return 1
  done &&
  [ "$(curl -fsS http://127.0.0.1/version.json)" = "$EXPECTED" ]
}

PREVIOUS=$(readlink -f "$BASE/current")
switch_to "$BASE/releases/$NAME"

if verify; then
  echo "DEPLOY_SUCCESS $NAME"
else
  switch_to "$PREVIOUS"
  echo "DEPLOY_FAILED $NAME, restored $PREVIOUS"
  exit 1
fi
