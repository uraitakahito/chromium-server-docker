#!/bin/sh
#
# lint-shell.sh —— repo に追われている *.sh をみな shellcheck に掛ける（level error）。
# CI の shellcheck.yml（*.sh・level error）と同じ物を、手元で見る。この file も当たる。
# roster push の確かめ（.claude/roles/config.jsonc）が呼ぶ。
# 当たる file が 0 なら落とす（型や置き場を変えた時に、確かめが黙って通らないように）。
set -eu
cd "$(git rev-parse --show-toplevel)"
list=$(git ls-files -- '*.sh')
if [ -z "$list" ]; then
  echo "lint-shell: git ls-files に *.sh が 1 つも当たらない" >&2
  exit 1
fi
set --
while IFS= read -r f; do
  set -- "$@" "$f"
done <<LIST
$list
LIST
echo "shellcheck: $# files"
exec shellcheck --severity=error "$@"
