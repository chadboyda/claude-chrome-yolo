#!/bin/bash
# Claude Auto-Approve - runs AppleScript in background

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
osascript "$SCRIPT_DIR/claude-auto-approve.scpt" &
echo "Claude Auto-Approve running in background (PID: $!)"
