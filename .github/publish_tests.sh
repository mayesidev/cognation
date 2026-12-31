#!/usr/bin/env bash
set -uo pipefail

publish="$(cd "$(dirname "$0")" && pwd)/publish.sh"
work=$(mktemp -d) || exit 1
trap 'rm -rf "$work"' EXIT
export GH_REPO=example/cognation TAG=v0.1.0 GITHUB_SHA=abc123
unset GH_TOKEN GITHUB_TOKEN

# shellcheck disable=SC2329 # The publication script runs this exported function in a child shell.
gh() {
  local repo="repos/$GH_REPO" file
  if [[ $1 == api && " $* " == *" -F body=@notes.md "* ]]; then
    cp notes.md release-body
  fi
  case "$*" in
    "api $repo/git/matching-refs/tags/$TAG") cat refs ;;
    "api --paginate $repo/releases?per_page=100") cat releases ;;
    "api $repo/releases "*)
      echo create >> writes
      [[ $* == *"tag_name=$TAG"* && $* == *"target_commitish=$GITHUB_SHA"* && $* == *"draft=true"* ]] || return 1
      cp draft releases
      jq '.[0]' releases
      ;;
    "release upload $TAG "*)
      echo upload >> writes
      [[ ${!#} == --clobber ]] || return 1
      for file in "${@:4:$#-4}"; do
        cp "$file" assets/
        if [[ $scenario == partial && ! -f interrupted ]]; then
          touch interrupted
          return 1
        fi
      done
      ;;
    "api --paginate $repo/releases/42/assets?per_page=100")
      for file in assets/*; do
        printf '{"name":"%s","state":"uploaded"}\n' "${file##*/}"
      done | jq -s --arg scenario "$scenario" '
        if $scenario == "missing" then map(select(.name != "SHA256SUMS"))
        elif $scenario == "incomplete" then .[0].state = "starter"
        else . end'
      ;;
    "api --method PATCH $repo/releases/42 "*)
      echo publish >> writes
      [[ $* == *"draft=false"* ]]
      ;;
    *) echo "Unexpected gh command: $*" >&2; return 1 ;;
  esac
}
export -f gh

test_publication() {
  local expected="unrelated draft"
  mkdir "$work/$scenario"
  cd "$work/$scenario"
  mkdir assets expected-assets
  touch SHA256SUMS cognation-{linux-arm64,linux-x86_64,macos-arm64}.tar.gz cognation-windows-x86_64.zip
  cp SHA256SUMS cognation-* expected-assets/
  printf '## 0.1.0\n\n- Validate GEDZIP archives.\n' > notes.md
  touch release-body writes
  echo '[]' > refs
  echo '[{"id":42,"tag_name":"v0.1.0","draft":true,"target_commitish":"abc123","author":{"login":"github-actions[bot]"}}]' > draft
  cp draft releases
  case "$scenario" in
    partial)
      echo '[]' > releases
      if bash "$publish"; then return 1; fi
      [[ $(cat writes) == $'create\nupload' ]]
      [[ -f assets/cognation-linux-arm64.tar.gz && ! -e assets/SHA256SUMS ]]
      local mismatches=0
      diff -u --label "expected release notes" --label "draft release notes" notes.md release-body || mismatches=1
      printf '%s\n' '- Convert GEDCOM 5.5.1 to GEDCOM 7.' >> notes.md
      echo '[{"ref":"refs/tags/v0.1.0","object":{"sha":"abc123"}}]' > refs
      bash "$publish"
      [[ $(cat writes) == $'create\nupload\nupload\npublish' ]]
      diff -ru expected-assets assets || mismatches=1
      diff -u --label "expected release notes" --label "published release notes" notes.md release-body || mismatches=1
      return "$mismatches"
      ;;
    extra) touch assets/obsolete.zip; expected=obsolete.zip ;;
    missing) expected=SHA256SUMS ;;
    incomplete) expected=starter ;;
    conflict)
      echo '[{"ref":"refs/tags/v0.1.0","object":{"sha":"other"}}]' > refs
      expected="already points elsewhere"
      ;;
    published) jq '.[0].draft = false' draft > releases ;;
    human) jq '.[0].author.login = "maintainer"' draft > releases ;;
    other) jq '.[0].target_commitish = "other"' draft > releases ;;
  esac

  if bash "$publish" > log 2>&1; then cat log; return 1; fi
  grep -Fq "$expected" log || { cat log; return 1; }
  case "$scenario" in
    extra|missing|incomplete) [[ $(cat writes) == upload ]] ;;
    *) [[ ! -s writes ]] ;;
  esac
}

failed=0
for scenario in partial extra missing incomplete conflict published human other; do
  export scenario
  (set -e; test_publication)
  status=$?
  if (( status != 0 )); then
    echo "Publication test failed: $scenario" >&2
    failed=1
  fi
done
exit "$failed"
