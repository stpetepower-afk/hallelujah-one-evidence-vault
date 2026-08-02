#!/bin/bash
# HALLELUJAH ONE™ One-Click Setup
# Install models and run first daily report

set -uo pipefail

echo "🕊️ HALLELUJAH ONE™ ONE-CLICK SETUP"
echo "====================================="

echo ""
echo "Step 1: Installing core models..."
for model in qwen2.5-coder:7b glm4:9b phi3:mini; do
  echo "  ⬇️  Pulling $model..."
  ollama pull "$model" > /dev/null 2>&1 && echo "  ✅ $model installed" || echo "  ⚠️  $model failed (continuing)"
done

echo ""
echo "Step 2: Running first daily evolution..."
"$(dirname \"$0\")/daily-evolution.sh"

echo ""
echo "✅ ONE-CLICK SETUP COMPLETE"
echo ""
echo "Next steps:"
echo "  1. Add to launchd for 9 AM runs (see AUTOMATION-SETUP.md)"
echo "  2. Run 'ollama serve' to keep Ollama running"
echo "  3. Check your evidence vault: ~/hallelujah-one/evidence/"