#!/bin/bash
# HALLELUJAH ONE™ RIM Score Hourly Tracker
# Logs RIM scores from HEOS to local evidence vault

set -uo pipefail

echo "🕊️ HALLELUJAH ONE™ RIM SCORE TRACKER"
echo "======================================"

DATE=$(date '+%Y-%m-%d')
TIME=$(date '+%H:%M:%S')
LOG_DIR="$HOME/hallelujah-one/evidence/rim-scores"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/$DATE-rim-scores.log"

# Check if HEOS is running locally
HEOS_URL="http://localhost:3000"

if curl -sf "$HEOS_URL" > /dev/null 2>&1; then
  echo "✅ HEOS is running at $HEOS_URL"
  
  # Try to fetch RIM scores from /dashboard (if available)
  # This is a placeholder — adjust the endpoint based on your actual API
  SCORES=$(curl -s "$HEOS_URL/api/dashboard" 2>/dev/null | grep -o '"rim[^}]*' || echo "endpoint not available")
  
  if [ -n "$SCORES" ] && [ "$SCORES" != "endpoint not available" ]; then
    echo "[$TIME] RIM Scores: $SCORES" >> "$LOG_FILE"
    echo "✅ Logged to $LOG_FILE"
  else
    echo "⚠️  HEOS running but RIM endpoint not available"
    echo "[$TIME] Status: HEOS running, endpoint check pending" >> "$LOG_FILE"
  fi
else
  echo "❌ HEOS is not running at $HEOS_URL"
  echo "To start: cd ~/HALLELUJAH-AI-ENTERPRISE && npm run dev"
  exit 1
fi

echo ""
echo "📊 Today's log: $LOG_FILE"