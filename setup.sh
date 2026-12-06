#!/usr/bin/env bash
# Replace the boilerplate-specific values with those of the new repository.
# Run once right after creating a repository from this template, then commit.
#
# Usage: ./setup.sh [<owner>/<repo>]
#   Without an argument, <owner>/<repo> is read from `git remote get-url origin`.
set -euo pipefail

TEMPLATE_SLUG="Tiryoh/boilerplate"
TEMPLATE_NAME="boilerplate"

cd "$(dirname "$0")"

if [ $# -ge 1 ]; then
  slug="$1"
else
  url="$(git remote get-url origin 2>/dev/null || true)"
  if [ -z "$url" ]; then
    echo "error: no origin remote. Pass <owner>/<repo> as an argument." >&2
    exit 1
  fi
  # Accept https://github.com/O/R(.git), git@github.com:O/R(.git), ssh://git@github.com/O/R(.git)
  slug="$(printf '%s\n' "$url" | sed -E 's#^.*github\.com[:/]##; s#\.git$##')"
fi

if ! printf '%s\n' "$slug" | grep -Eq '^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$'; then
  echo "error: \"$slug\" is not in the form <owner>/<repo>." >&2
  exit 1
fi
if [ "$slug" = "$TEMPLATE_SLUG" ]; then
  echo "error: this is the template repository itself. Nothing to replace." >&2
  exit 1
fi
# After `git init`, there are no commits and every template file is untracked,
# so check for uncommitted changes only when HEAD exists.
if git rev-parse -q --verify HEAD >/dev/null && [ -n "$(git status --porcelain)" ]; then
  echo "error: the working tree has uncommitted changes. Commit or stash them first." >&2
  exit 1
fi

repo="${slug#*/}"
year="$(date +%Y)"

# Rewrite a file through a temporary file so that GNU and BSD sed behave the same.
rewrite() {
  local file="$1"
  shift
  local tmp
  tmp="$(mktemp)"
  sed "$@" "$file" >"$tmp"
  if ! cmp -s "$file" "$tmp"; then
    cat "$tmp" >"$file"
    echo "updated: $file"
  fi
  rm -f "$tmp"
}

# 1. Repository URLs and the clone directory name.
#    Exact matches only, so shared references such as Tiryoh/commit-provenance stay.
#    Untracked files are included for repositories started with `git init`.
git ls-files -z --cached --others --exclude-standard | while IFS= read -r -d '' file; do
  # setup.sh is removed and README.md is replaced below.
  case "$file" in setup.sh | README.md) continue ;; esac
  grep -Iq . "$file" 2>/dev/null || continue
  rewrite "$file" \
    -e "s#${TEMPLATE_SLUG}#${slug}#g" \
    -e "s#cd ${TEMPLATE_NAME}\$#cd ${repo}#"
done

# 2. Copyright year.
rewrite LICENSE -E -e "s/^Copyright \\(c\\) [0-9]{4}/Copyright (c) ${year}/"

# 3. Replace the template README with a stub for the new project.
printf '# %s\n' "$repo" >README.md
echo "updated: README.md"

# 4. Enable the commit-msg hook.
if command -v prek >/dev/null 2>&1; then
  prek install
elif command -v pre-commit >/dev/null 2>&1; then
  pre-commit install
else
  echo "warning: neither prek nor pre-commit is installed. Install one and run \`prek install\`." >&2
fi

# 5. This script is not needed after setup.
rm -f setup.sh
echo "removed: setup.sh"

echo
echo "Fill in these by hand:"
git grep -n --untracked 'TODO' -- . || true
grep -n '^Copyright' LICENSE | sed 's/^/LICENSE:/; s/$/  (check the copyright holder)/'
echo
echo "Then review the changes and commit."
