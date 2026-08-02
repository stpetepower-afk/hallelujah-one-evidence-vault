#!/bin/bash
# HALLELUJAH ONE™ Model Comparison
# Benchmark multiple models side-by-side

set -uo pipefail

echo "🕊️ HALLELUJAH ONE™ MODEL COMPARISON"
echo "====================================="

if ! curl -sf http://localhost:11434 > /dev/null 2>&1; then
  echo "❌ Ollama is not running"
  echo "To start: ollama serve"
  exit 1
fi

echo ""
echo "📦 Installed Models:"
ollama list 2>/dev/null | tail -n +2 | while read -r line; do
  model=$(echo "$line" | awk '{print $1}')
  echo ""
  echo "Testing: $model"
  echo "---"
  
  START=$(date +%s%N)
  response=$(ollama run "$model" "Respond with exactly: BENCH" 2>/dev/null | head -1)
  END=$(date +%s%N)
  
  ms=$(( (END - START) / 1000000 ))
  echo "Response: $response"
  echo "Time: ~${ms}ms"
done

echo ""
echo "✅ Comparison complete"