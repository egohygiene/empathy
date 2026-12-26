#!/usr/bin/env bash
# Verify the pinned public sources in a disposable worktree. No network access.
set -euo pipefail

owner=eddf48201673b660955c9dd621f464caf0680cb4
consumer=c3eb64b8087face7504e7571dc8396c19525649f
filament=${1:?Pass a Filament Git checkout}
test "$(prettier --version)" = 3.6.2
test "$(editorconfig --version 2>&1 | tail -n 1)" = "EditorConfig Python Core Version 0.17.1"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git show "$owner:.editorconfig" >"$tmp/baseline"
git show "$owner:.gitattributes" >"$tmp/attributes"
git show "$owner:egolint/.config/lint/javascript/prettier.config.mjs" >"$tmp/prettier.mjs"
mkdir "$tmp/pilot"
git -C "$filament" archive "$consumer" | tar -xf - -C "$tmp/pilot"
cd "$tmp/pilot"
test ! -e .editorconfig
test ! -e .gitattributes
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_ATTR_NOSYSTEM=1
git init -q
git config core.autocrlf false
git add -f .
test "$(git ls-files | wc -l)" -eq 23
git check-attr eol -- README.md foundation/gitignore.manifest.json
cp "$tmp/attributes" .gitattributes

# Preserve a consumer-owned suffix and a nested override across two upgrades.
printf '\n[*.txt]\nindent_size = 3\n' >"$tmp/local"
mkdir -p samples/child
printf '[*.txt]\nindent_size = 6\n' >samples/child/.editorconfig
cp samples/child/.editorconfig "$tmp/nested"
printf 'root = true\n\n[*]\nindent_size = 8\n' >"$tmp/prior"
cat "$tmp/prior" "$tmp/local" >.editorconfig
update() {
	cat "$1" "$tmp/local" | cmp - .editorconfig
	cat "$tmp/baseline" "$tmp/local" >.editorconfig
	cmp "$tmp/nested" samples/child/.editorconfig
}
update "$tmp/prior"
update "$tmp/baseline"
cat "$tmp/baseline" "$tmp/local" | cmp - .editorconfig

check() {
	local file=$1 line=$2
	shift 2
	editorconfig "$PWD/$file" >"$tmp/properties"
	for value in charset=utf-8 insert_final_newline=true "end_of_line=$line" "$@"; do
		grep -Fxq "$value" "$tmp/properties"
	done
	test "$(git check-attr eol -- "$file")" = "$file: eol: $line"
	printf 'verified %s\n' "$file"
}
check README.md lf indent_size=2 trim_trailing_whitespace=false max_line_length=off
check docs/foundation/gitignore/README.md lf indent_size=2 trim_trailing_whitespace=false
check foundation/gitignore.manifest.json lf indent_size=2 indent_style=space
check .gitignore lf indent_size=4 indent_style=space trim_trailing_whitespace=true
check samples/Makefile lf indent_style=tab
check samples/build.sh lf indent_size=2
check samples/start.cmd crlf
check samples/start.bat crlf
check samples/root.txt lf indent_size=3
check samples/child/notes.txt lf indent_size=6

# Compare real inputs without modifying any of them.
before=$(git write-tree)
git add --renormalize .
test "$(git write-tree)" = "$before"
git diff --exit-code -- .
git ls-files --eol >"$tmp/eol"
test "$(grep -c '^i/lf[[:space:]]' "$tmp/eol")" -eq 23
git ls-files '*.md' '*.json' | while IFS= read -r file; do
	prettier --config "$tmp/prettier.mjs" "$file" >"$tmp/output"
	if ! cmp -s "$file" "$tmp/output"; then
		printf 'format review: %s\n' "$file"
	fi
done
printf '{\n"topic":1\n}\n' | prettier --config "$tmp/prettier.mjs" --stdin-filepath fixture.json --no-editorconfig >"$tmp/json"
grep -Fxq '  "topic": 1' "$tmp/json"
printf 'one  \ntwo\n' >"$tmp/hard-break.md"
prettier --config "$tmp/prettier.mjs" "$tmp/hard-break.md" | cmp - "$tmp/hard-break.md"
