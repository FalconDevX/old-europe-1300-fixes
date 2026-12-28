#!/bin/sh
# Builds dist/old-europe-1300-fixes-<version>.zip from the last commit.
# Unpack it into Documents/Paradox Interactive/Hearts of Iron IV/mod
set -e
cd "$(dirname "$0")"
name=old-europe-1300-fixes
version=$(sed -n 's/^version="\(.*\)"/\1/p' descriptor.mod)
rm -rf dist
mkdir -p dist
{ cat descriptor.mod; printf 'path="mod/%s"\n' "$name"; } > "dist/$name.mod"
git archive --format=zip --prefix="$name/" -o "dist/$name-$version.zip" HEAD \
  common gfx interface localisation descriptor.mod README.md PORTRAITS.md
python -c 'import sys, zipfile; zipfile.ZipFile(sys.argv[1], "a", zipfile.ZIP_DEFLATED).write(sys.argv[2], sys.argv[3])' \
  "dist/$name-$version.zip" "dist/$name.mod" "$name.mod"
echo "dist/$name-$version.zip"
