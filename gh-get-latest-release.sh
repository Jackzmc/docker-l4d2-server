#!/bin/bash
set -euo pipefail
SM_REPO="alliedmodders/sourcemod"
MM_REPO="alliedmodders/metamod-source"

# MM_STABLE=$(curl -fsSL "https://api.github.com/repos/$MM_REPO/releases/latest" \
#     | jq -r '.tag_name' 2>/dev/null || true)
# MM_DEV=$(curl -fsSL "https://api.github.com/repos/$MM_REPO/releases?per_page=100" \
#     | jq -r 'map(select(.prerelease)) | sort_by(.published_at) | last | .tag_name // ""')

# SM_STABLE=$(curl -fsSL "https://api.github.com/repos/$SM_REPO/releases/latest" \
#     | jq -r '.tag_name' 2>/dev/null || true)
# SM_DEV=$(curl -fsSL "https://api.github.com/repos/$SM_REPO/releases?per_page=100" \
#     | jq -r 'map(select(.prerelease)) | sort_by(.published_at) | last | .tag_name // ""')


MM_STABLE=1.12.0.1231
MM_DEV=2.0.0.1494
SM_STABLE=1.12.0.7265
SM_DEV=1.13.0.7503
  
if [ -z "$MM_DEV" ]; then
  echo "::error::no prerelease found in $MM_REPO" >&2
  exit 1
fi
if [ -z "$SM_DEV" ]; then
  echo "::error::no prerelease found in $SM_REPO" >&2
  exit 1
fi

echo "MM_STABLE=$MM_STABLE" #>> "$FORGEJO_OUTPUT"
echo "MM_DEV=$MM_DEV" #>> "$FORGEJO_OUTPUT"
MM_STABLE_MAJOR="${MM_STABLE%.*.*}"
MM_STABLE_BUILD="${MM_STABLE##*.}"
MM_DEV_MAJOR="${MM_DEV%.*.*}"
MM_DEV_BUILD="${MM_DEV##*.}"
echo
echo "SM_STABLE=$SM_STABLE"
echo "SM_DEV=$SM_DEV"
SM_STABLE_MAJOR="${SM_STABLE%.*.*}"
SM_STABLE_BUILD="${SM_STABLE##*.}"
SM_DEV_MAJOR="${SM_DEV%.*.*}"
SM_DEV_BUILD="${SM_DEV##*.}"


matrix=$(jq -nc \
  --arg sm_s_m "$SM_STABLE_MAJOR" --arg sm_s_b "$SM_STABLE_BUILD" --arg sm_d_m "$SM_DEV_MAJOR" --arg sm_d_b "$SM_DEV_BUILD" \
  --arg mm_s_m "$MM_STABLE_MAJOR" --arg mm_s_b "$MM_STABLE_BUILD" --arg mm_d_m "$MM_DEV_MAJOR" --arg mm_d_b "$MM_DEV_BUILD" \
  '[
     {sm_major:$sm_s_m, sm_build:$sm_s_b, mm_major:$mm_s_m, mm_build:$mm_s_b},
     {sm_major:$sm_d_m, sm_build:$sm_d_b, mm_major:$mm_d_m, mm_build:$mm_d_b}
   ]
   | map(select(.sm_major != "" and .sm_build != "" and .mm_major != "" and .mm_build != ""))
   | unique_by(.sm_major, .sm_build)')


echo "$matrix"
echo "matrix=$matrix" >> "$FORGEJO_OUTPUT