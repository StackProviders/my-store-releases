#!/usr/bin/env bash
# Unpacks the app's source here. The private source repo leaves it, encrypted,
# in a draft release, which only people who can write to this repo can see.
# The key is the SHA-256 of the upload keystore, a secret both repos hold.
set -euo pipefail
sealed="${RUNNER_TEMP:-.}/source.sealed"
gh api -H 'Accept: application/octet-stream' "repos/$GITHUB_REPOSITORY/releases/assets/$SOURCE_ASSET" > "$sealed"
[ "$(sha256sum < "$sealed" | cut -d' ' -f1)" = "$SOURCE_SHA256" ] || { echo '::error::the source is not the file that was handed over'; exit 1; }
SOURCE_KEY=$(printf '%s' "$KEYSTORE_BASE64" | tr -d ' \r\n' | base64 --decode | sha256sum | cut -d' ' -f1)
export SOURCE_KEY
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass env:SOURCE_KEY < "$sealed" | tar -xz ||
  { echo '::error::the source does not open: ANDROID_KEYSTORE_BASE64 differs between the two repos'; exit 1; }
rm -f "$sealed"
[ "$(sed -n 's/^version:[[:space:]]*//p' pubspec.yaml | tr -d ' \r')" = "$APP_LABEL" ] ||
  { echo '::error::the source holds another version than the one announced'; exit 1; }
echo "The source of My Store $APP_LABEL is here."
