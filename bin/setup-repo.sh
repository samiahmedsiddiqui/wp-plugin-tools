#!/usr/bin/env bash
#
# Applies the shared repository settings to a plugin's GitHub repository.
#
#   bin/setup-repo.sh OWNER/REPO [plugin-dir]
#
# Runs brand-kit's setup-repo.sh (BRAND_KIT, or ../brand-kit next to this
# repository), then reminds you of the deploy secrets. With a plugin-dir, the
# About details come from its .brand-kit.json.
#
set -euo pipefail

REPO="${1:-}"
if [[ -z "$REPO" || "$REPO" != */* ]]; then
	echo "Usage: $0 OWNER/REPO [plugin-dir]" >&2
	exit 1
fi

TOOLS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BRAND_KIT="${BRAND_KIT:-$TOOLS_DIR/../brand-kit}"
if [[ ! -x "$BRAND_KIT/bin/setup-repo.sh" ]]; then
	echo "brand-kit not found at $BRAND_KIT. Clone it next to wp-plugin-tools:" >&2
	echo "  git clone https://github.com/trunkcode/brand-kit.git" >&2
	exit 1
fi

"$BRAND_KIT/bin/setup-repo.sh" "$@"

missing=()
for secret in SVN_USERNAME SVN_PASSWORD; do
	gh secret list --repo "$REPO" --json name --jq '.[].name' | grep -qx "$secret" || missing+=("$secret")
done
if (( ${#missing[@]} )); then
	echo "  Reminder: add ${missing[*]} (Settings → Secrets and variables → Actions) before the first release."
	echo "  SVN_PASSWORD is the SVN password from your WordPress.org profile (Account & Security), not your login password."
fi
