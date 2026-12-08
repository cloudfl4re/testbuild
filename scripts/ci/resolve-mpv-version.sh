#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

mpv_repo_url="${MPV_REPO_URL:-https://github.com/cloudfl4re/mpv.git}"
mpv_input="${MPV_REF_INPUT:-latest-commit}"

latest_mpv_commit() {
  local ref
  ref="$(git ls-remote "$mpv_repo_url" HEAD | awk 'NR == 1 {print $1}')"
  [[ "$ref" =~ ^[0-9a-f]{40}$ ]] || die "could not resolve latest mpv commit from $mpv_repo_url"
  printf '%s\n' "$ref"
}

if [[ "$mpv_input" == latest-* ]]; then
  mpv_ref="$(latest_mpv_commit)"
else
  mpv_ref="$mpv_input"
fi

require_mpv_source_ref "$mpv_ref"

log "mpv_repo_url=$mpv_repo_url"
log "mpv_ref=$mpv_ref"

if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
  {
    echo "mpv_repo_url=$mpv_repo_url"
    echo "mpv_ref=$mpv_ref"
  } >>"$GITHUB_OUTPUT"
else
  printf 'mpv_repo_url=%s\nmpv_ref=%s\n' "$mpv_repo_url" "$mpv_ref"
fi
