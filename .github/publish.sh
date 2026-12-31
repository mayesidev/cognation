#!/usr/bin/env bash
set -euo pipefail

repo="repos/$GH_REPO"
target=$(gh api "$repo/git/matching-refs/tags/$TAG" |
  jq -r --arg tag "$TAG" '.[] | select(.ref == ("refs/tags/" + $tag)) | .object.sha')
if [[ -n $target && $target != "$GITHUB_SHA" ]]; then
  echo "::error::$TAG already points elsewhere. Retry the original release run."
  exit 1
fi

release=$(gh api --paginate "$repo/releases?per_page=100" |
  jq -c --arg tag "$TAG" '.[] | select(.tag_name == $tag)')
if [[ -z $release ]]; then
  id=$(gh api "$repo/releases" -f tag_name="$TAG" -f target_commitish="$GITHUB_SHA" \
    -f name="$TAG" -F body=@notes.md -F draft=true | jq -er '.id')
elif ! id=$(jq -ser --arg sha "$GITHUB_SHA" '
  select(length == 1) | .[0] |
  select(.draft and .target_commitish == $sha and .author.login == "github-actions[bot]") | .id
' <<< "$release"); then
  echo "::error::Refusing to replace an existing release or unrelated draft for $TAG."
  exit 1
fi

assets=(cognation-{linux-arm64,linux-x86_64,macos-arm64}.tar.gz cognation-windows-x86_64.zip SHA256SUMS)
gh release upload "$TAG" "${assets[@]}" --clobber
expected=$(printf '%s\tuploaded\n' "${assets[@]}" | LC_ALL=C sort)
actual=$(gh api --paginate "$repo/releases/$id/assets?per_page=100" |
  jq -r '.[] | [.name, .state] | @tsv' | LC_ALL=C sort)
if ! diff -u --label expected --label draft <(echo "$expected") <(echo "$actual"); then
  echo "::error::Draft assets differ from the verified bundle. Leaving $TAG unpublished."
  exit 1
fi

gh api --method PATCH "$repo/releases/$id" -F draft=false -f name="$TAG" -F body=@notes.md --silent
