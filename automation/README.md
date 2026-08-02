# HALLELUJAH ONE™ Automation Scripts

Local automation for Ollama monitoring, RIM score tracking, and daily evolution reports.

## Scripts

### `daily-evolution.sh`
Generates a daily report on system metrics and AI-generated insights.

**Run:**
```bash
bash automation/daily-evolution.sh
```

**Output:** `~/hallelujah-one/evidence/daily-report-YYYY-MM-DD.md`

**Fixed issues:**
- Heredoc delimiter changed from `EOF` to `REPORT_EOF` so variables expand correctly
- Newlines in insights render properly with `printf`
- Consistent model (`qwen2.5-coder:7b`) for all inference

### `ollama-monitor.sh`
Quick health check for Ollama daemon.

**Run:**
```bash
bash automation/ollama-monitor.sh
```

**Checks:**
- Ollama server running at localhost:11434
- Installed models
- Response time (~ms)

### `rim-score-hourly.sh`
Logs RIM scores from HEOS (if running locally).

**Run:**
```bash
bash automation/rim-score-hourly.sh
```

**Output:** `~/hallelujah-one/evidence/rim-scores/YYYY-MM-DD-rim-scores.log`

### `backup-knowledge.sh`
Archives your knowledge vault for safekeeping.

**Run:**
```bash
bash automation/backup-knowledge.sh
```

**Output:** `~/hallelujah-one/backups/knowledge-vault-YYYYMMDD-HHMMSS.tar.gz`

### `compare-models.sh`
Benchmarks multiple models side-by-side.

**Run:**
```bash
bash automation/compare-models.sh
```

**Output:** Response times and outputs for each installed model.

### `one-click-setup.sh`
Installs core models and runs the first daily report.

**Run:**
```bash
bash automation/one-click-setup.sh
```

## Setup

1. Copy `.env.example` to `.env` and update paths/endpoints as needed
2. Make scripts executable:
   ```bash
   chmod +x automation/*.sh
   ```
3. Add to launchd for scheduling (macOS):
   ```bash
   # Example for daily report at 9 AM
   launchctl load ~/Library/LaunchAgents/com.hallelujah.daily-evolution.plist
   ```

## Prerequisites

- **Ollama** running at `localhost:11434`
- **HEOS** (optional) running at `localhost:3000` for RIM score tracking
- bash, curl

## Notes

- All scripts use `set -uo pipefail` for robustness
- Reports go to `~/hallelujah-one/evidence/` (created automatically)
- Logs in `~/hallelujah-one/logs/` (create manually if needed)
- Models default to `qwen2.5-coder:7b` — adjust in scripts or `.env` as needed