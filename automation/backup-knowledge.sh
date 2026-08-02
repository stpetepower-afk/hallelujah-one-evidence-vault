#!/bin/bash
# HALLELUJAH ONE™ Knowledge Vault Backup
# Archives the knowledge vault for safekeeping

set -uo pipefail

echo "🕊️ HALLELUJAH ONE™ KNOWLEDGE BACKUP"
echo "====================================="

DATE=$(date '+%Y%m%d-%H%M%S')
BACKUP_DIR="$HOME/hallelujah-one/backups"
mkdir -p "$BACKUP_DIR"

if [ -d "$HOME/hallelujah-one/knowledge-vault" ]; then
  BACKUP_FILE="$BACKUP_DIR/knowledge-vault-$DATE.tar.gz"
  tar -czf "$BACKUP_FILE" "$HOME/hallelujah-one/knowledge-vault/" 2>/dev/null
  echo "✅ Backup created: $BACKUP_FILE"
  echo "📊 Size: $(du -h \"$BACKUP_FILE\" | cut -f1)"
else
  echo "⚠️  No knowledge vault found at $HOME/hallelujah-one/knowledge-vault"
  exit 1
fi

echo ""
echo "✅ Backup complete"