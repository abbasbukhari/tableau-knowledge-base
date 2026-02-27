#!/bin/bash

# Navigate to the folder containing this script (works anywhere on iCloud Drive)
cd "$(dirname "$0")"

clear
echo "================================================"
echo "  📊 Tableau Knowledge Base — GitHub Push"
echo "================================================"
echo ""
echo "📁 Folder: $(pwd)"
echo "🔗 Repo:   https://github.com/abbasbukhari/tableau-knowledge-base"
echo ""

# Stage any new changes
git add .

# Check if there's anything to commit
if git diff --cached --quiet; then
    echo "✅ No new changes — everything is already up to date."
else
    echo "📝 New changes detected. Committing..."
    git commit -m "Update notes — $(date '+%Y-%m-%d')"
    echo "✅ Committed."
fi

echo ""
echo "🚀 Pushing to GitHub..."
echo ""
echo "⚠️  When prompted for password, paste your GitHub Personal Access Token"
echo "   (not your GitHub password — get one at: github.com/settings/tokens)"
echo ""

git push -u origin main

echo ""
echo "================================================"
echo "  ✅ Done!"
echo "  View live at: https://github.com/abbasbukhari/tableau-knowledge-base"
echo "================================================"
echo ""
read -p "Press Enter to close this window..."
