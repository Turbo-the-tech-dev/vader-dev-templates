#!/usr/bin/env bash
set -euo pipefail

# Imperial Fleet-Init Daemon (fleet-init-daemon.sh)
# "Keep the Fleet Synchronized. Hyperspace Auto-Link."

WORKSPACE_DIR="$HOME"
SYNC_INTERVAL=3600 # Every hour

sync_repos() {
    echo "S) Starting background fleet sync..."
    # Get list of all repos with the 'turbo-fleet' topic
    repos=$(gh repo list --limit 200 --topic "turbo-fleet" --json name -q '.[].name')
    
    for repo in $repos; do
        target_dir="$WORKSPACE_DIR/$repo"
        if [ ! -d "$target_dir" ]; then
            echo "A) Auto-cloning new fleet asset: $repo"
            gh repo clone "$repo" "$target_dir"
        else
            echo "P) Pulling updates for $repo"
            cd "$target_dir" && git pull --quiet && cd - > /dev/null
        fi
    done
}

# Main loop
while true; do
    sync_repos
    sleep "$SYNC_INTERVAL"
done
