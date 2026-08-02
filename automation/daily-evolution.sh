#!/bin/bash
# HALLELUJAH ONE™ Daily Evolution Engine v2.0
# Measures, learns, and suggests improvements.

set -uo pipefail

echo "🕊️ HALLELUJAH ONE™ DAILY EVOLUTION v2.0"
echo "=========================================="

DATE=$(date '+%Y-%m-%d')
REPORT_DIR="$HOME/hallelujah-one/evidence"
INSIGHT_MODEL="qwen2.5-coder:7b"   # matches your setup guide; change if you like
mkdir -p "$REPORT_DIR"
REPORT_FILE="$REPORT_DIR/daily-report-$DATE.md"

# 1. System metrics
echo "📊 COLLECTING METRICS..."

if curl -sf http://localhost:11434 > /dev/null 2>&1; then
  OLLAMA_STATUS="✅ Running"
  START_TIME=$(date +%s%N)
  curl -s http://localhost:11434/api/generate \
    -d "{\"model\": \"$INSIGHT_MODEL\", \"prompt\": \"OK\", \"stream\": false}" \
    > /dev/null 2>&1
  END_TIME=$(date +%s%N)
  RESPONSE_TIME=$(( (END_TIME - START_TIME) / 1000000 ))  # ms
else
  OLLAMA_STATUS="❌ Not running"
  RESPONSE_TIME="N/A"
fi

MODEL_LIST=$(ollama list 2>/dev/null | tail -n +2 | awk '{print $1}' | paste -sd ", " -)
MODEL_COUNT=$(ollama list 2>/dev/null | tail -n +2 | grep -c . | tr -d ' ')
[ -z "$MODEL_LIST" ] && MODEL_LIST="(none detected)"

if curl -sf http://localhost:3000 > /dev/null 2>&1; then
  WEBUI_STATUS="✅ Running"
else
  WEBUI_STATUS="❌ Not running"
fi

# 2. AI-generated insights
echo "🧠 GENERATING INSIGHTS WITH LOCAL AI..."
INSIGHTS=$(ollama run "$INSIGHT_MODEL" "Based on this system state, suggest 3 specific, easy-to-implement improvements for the next 24 hours:
- Ollama: $OLLAMA_STATUS, response ~${RESPONSE_TIME}ms
- Models: $MODEL_LIST ($MODEL_COUNT total)
- Web UI: $WEBUI_STATUS
This is a local AI environment called Hallelujah ONE. Be concrete and actionable." 2>/dev/null)

if [ -z "$INSIGHTS" ]; then
  INSIGHTS=$(printf '1. Install a new model (e.g., deepseek-coder).\n2. Add a scheduled job for automated reports.\n3. Test the MCP bridge with Claude Desktop.')
fi

# 3. Write the report (inner heredoc uses a DIFFERENT, unquoted delimiter so vars expand)
cat > "$REPORT_FILE" << REPORT_EOF
# HALLELUJAH ONE™ DAILY EVOLUTION REPORT

**Date:** $DATE

## 📊 System Metrics
- **Ollama Server:** $OLLAMA_STATUS (response ~${RESPONSE_TIME}ms)
- **Models Installed:** $MODEL_LIST
- **Total Models:** $MODEL_COUNT
- **Web UI:** $WEBUI_STATUS

## 🧠 AI-Generated Insights
$INSIGHTS

## 📝 Human Notes
- [Add your discoveries, experiments, or observations here]

## 🎯 Tomorrow's Priority
- [Pick one insight to implement]

## ✅ Today's Achievements
- [List what you accomplished]
REPORT_EOF

echo "- $DATE: Report generated" >> "$REPORT_DIR/daily-reports.md"

echo "✅ Daily report created: $REPORT_FILE"
echo ""
echo "📋 Summary:  Models: $MODEL_COUNT | Ollama: $OLLAMA_STATUS | Web UI: $WEBUI_STATUS"
echo "💡 View it with:  cat \"$REPORT_FILE\""