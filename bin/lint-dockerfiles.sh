#!/bin/sh
#
# lint-dockerfiles.sh —— repo に追われている Dockerfile をみな（attic の物も）hadolint に掛ける。
# CI の hadolint.yml（**/Dockerfile・failure-threshold error）と同じ物を、手元で見る。
# roster push の確かめ（.claude/roles/config.jsonc）が呼ぶ。.hadolint.yaml は hadolint が repo の根から読む。
# 当たる file が 0 なら落とす（型や置き場を変えた時に、確かめが黙って通らないように）。
set -eu
cd "$(git rev-parse --show-toplevel)"
list=$(git ls-files -- '*Dockerfile')
if [ -z "$list" ]; then
  echo "lint-dockerfiles: git ls-files に Dockerfile が 1 つも当たらない" >&2
  exit 1
fi
set --
while IFS= read -r f; do
  set -- "$@" "$f"
done <<LIST
$list
LIST
echo "hadolint: $# files"
exec hadolint --failure-threshold error "$@"
