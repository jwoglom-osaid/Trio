#!/bin/bash
if [ "$(git rev-list --count @{u}..HEAD 2>/dev/null)" -gt 0 ]; then
    echo "Has unpushed commits. Are you sure?"
    read || exit 1
fi

# Re-enable the workflow in case it was disabled (manually, or by GitHub after
# 60 days of repo inactivity); dispatching a disabled workflow fails with HTTP 422.
# The enable endpoint is idempotent, so this is a no-op when already active.
gh api -X PUT repos/jwoglom-osaid/Trio/actions/workflows/build_trio.yml/enable || exit 1

gh workflow run build_trio.yml --ref dev -f skip_upstream_sync=true --repo jwoglom-osaid/Trio

