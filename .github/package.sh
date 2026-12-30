#!/usr/bin/env bash
set -euo pipefail

if [[ -n $TAG ]]; then
  awk -v version="${TAG#v}" '{ print } /^Package \{$/ { print "    version: \"" version "\"" }' \
    package.blood > package.blood.tmp
  grep -Fx "    version: \"${TAG#v}\"" package.blood.tmp
  mv package.blood.tmp package.blood
fi

name="cognation-$TARGET"
compiler=$(mise where blood | tr -d '\r')
binary=cognation
if [[ $RUNNER_OS == Windows ]]; then
  binary=cognation.exe
  compiler=$(cygpath -u "$compiler")
fi

blood build --release -o "$binary"
mkdir -p "$name/blood" dist
cp "$binary" LICENSE NOTICE "$name/"
cp "$compiler"/{LICENSE,THIRD-PARTY-NOTICES.md,UNICODE-LICENSE.txt} "$name/blood/"

smoke=$(mktemp -d)
trap 'rm -rf "$smoke"' EXIT
if [[ $RUNNER_OS == Windows ]]; then
  # Windows ships bsdtar, which can write ZIP archives.
  archive="dist/$name.zip"
  /c/Windows/System32/tar.exe -acf "$archive" "$name"
  /c/Windows/System32/tar.exe -xf "$archive" -C "$smoke"
else
  archive="dist/$name.tar.gz"
  tar -czf "$archive" "$name"
  tar -xzf "$archive" -C "$smoke"
fi

cd "$smoke"
printf '\357\273\2770 HEAD\n1 GEDC\n2 VERS 7.0\n0 TRLR\n' > family.ged
PATH=/usr/bin:/bin "./$name/$binary" validate family.ged
