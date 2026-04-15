#!/bin/bash
# Partner Program Designer — one-line installer
# Usage: bash <(curl -s https://raw.githubusercontent.com/agent-growth-architects/partner-program-designer/main/install.sh)

set -e

DEST="$HOME/.claude/skills/partner-program-designer"
REPO="https://raw.githubusercontent.com/agent-growth-architects/partner-program-designer/main"

echo ""
echo "  Partner Program Designer — Installing..."
echo ""

mkdir -p "$DEST"

curl -sL "$REPO/SKILL.md" -o "$DEST/SKILL.md"
curl -sL "$REPO/template-reference.html" -o "$DEST/template-reference.html"

echo "  Done! Skill installed to $DEST"
echo ""
echo "  Next steps:"
echo "  1. Restart Claude Code (or open a new session)"
echo "  2. Type: /partner-program-designer"
echo "  3. Answer 6 questions about your business"
echo "  4. Get a full HTML with interactive calculator"
echo ""
