#!/usr/bin/env bash
set -euo pipefail

work=$(mktemp -d)
root=$PWD
cleanup() {
  if [[ -f $work/package.blood ]]; then cp "$work/package.blood" "$root/package.blood"; fi
  if [[ -f $work/main.blood ]]; then cp "$work/main.blood" "$root/cli/main.blood"; fi
  rm -rf "$work"
}
trap cleanup EXIT

version=dev
if [[ -n $TAG ]]; then
  [[ $TAG =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
  version=${TAG#v}
  cp package.blood cli/main.blood "$work/"
  awk -v version="$version" '/^    version:/ { next } { print } /^Package \{$/ { print "    version: \"" version "\"" }' \
    "$work/package.blood" > package.blood
  grep -Fx "    version: \"$version\"" package.blood
  sed "s/^priv const CLI_VERSION: str = .*/priv const CLI_VERSION: str = \"$version\"/" "$work/main.blood" > cli/main.blood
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

smoke="$work/smoke"
mkdir "$smoke"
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
export PATH=/usr/bin:/bin
cli="./$name/$binary"
reported=$("$cli" --version)
if [[ ${reported%$'\r'} != "cognation $version" ]]; then
  echo "Expected cognation $version, received $reported" >&2
  exit 1
fi
echo "$reported"
printf '0 HEAD\n1 SOUR Test\n1 SUBM @S@\n1 GEDC\n2 VERS 5.5.1\n2 FORM LINEAGE-LINKED\n1 CHAR UTF-8\n0 @S@ SUBM\n1 NAME Jo\n0 TRLR\n' > family.ged
"$cli" validate family.ged
"$cli" convert family.ged gedcom.ged
"$cli" validate gedcom.ged
if [[ $RUNNER_OS == Windows ]]; then
  /c/Windows/System32/tar.exe -acf family.zip gedcom.ged
  mv family.zip family.gdz
else
  zip -q family.gdz gedcom.ged
fi
"$cli" validate family.gdz
