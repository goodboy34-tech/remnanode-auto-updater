#!/bin/bash
# RemnaNode Auto-Update Script
# Performs:
# 1. remnanode update (attempt 1) - confirm 'yes' to prompts
# 2. remnanode update (attempt 2) - ensure latest state
# 3. remnanode core-update - select 2nd option, decline backup

echo "🚀 Starting RemnaNode Update Sequence..."

echo "--- [1/3] Running first node update ---"
# Pipe 'y' to confirm updates/migrations
printf "y\ny\ny\n" | sudo remnanode update || true

echo "--- [2/3] Running second node update (ensure latest version) ---"
printf "y\ny\ny\n" | sudo remnanode update

echo "--- [3/3] Updating Xray Core to Option 2 ---"
# Input sequence:
# 2 = Select 2nd version in menu
# n = Do NOT keep backup file
printf "1\nn\n" | sudo remnanode core-update

echo "✅ Automation finished!"
