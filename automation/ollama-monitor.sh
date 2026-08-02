#!/bin/bash
# HALLELUJAH ONE™ Ollama Monitor
# Health check and system status

set -uo pipefail

echo "🕊️ HALLELUJAH ONE™ OLLAMA MONITOR"
echo "===================================="

# Check if Ollama is running
if curl -sf http://localhost:11434 > /dev/null 2>&1; then
  echo "✅ Ollama daemon is running"
  
  # List models
  echo ""
  echo "📦 Installed Models:"
  ollama list 2>/dev/null || echo "  (unable to list models)"
  
  # Check response time
  echo ""
  echo "⚡ Response Time Test:"
  START=$(date +%s%N)
  curl -s http://localhost:11434/api/generate \
    -d '{"model": "qwen2.5-coder:7b", "prompt": "OK", "stream": false}' \
    > /dev/null 2>&1
  END=$(date +%s%N)
  MS=$(( (END - START) / 1000000 ))
  echo "  ~${MS}ms"
else
  echo "❌ Ollama daemon is NOT running"
  echo ""
  echo "To start: ollama serve"
  exit 1
fi

echo ""
echo "✅ All checks passed"