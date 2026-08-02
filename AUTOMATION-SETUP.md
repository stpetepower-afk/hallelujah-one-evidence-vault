# 🕊️ HALLELUJAH ONE™ AUTOMATION — SETUP GUIDE

**Status:** Ready for production  
**Last Updated:** 2026-08-02

---

## ✅ WHAT YOU NOW HAVE

All 6 automation scripts are committed and ready:

1. ✅ **daily-evolution.sh** — Daily report generator (FIXED heredoc bug)
2. ✅ **ollama-monitor.sh** — Health check
3. ✅ **rim-score-hourly.sh** — HEOS RIM tracking
4. ✅ **backup-knowledge.sh** — Backup vault
5. ✅ **compare-models.sh** — Model benchmarking
6. ✅ **one-click-setup.sh** — Auto-install & run
7. ✅ **docs/SECURITY-ROTATION.md** — Credential rotation guide
8. ✅ **docs/MASTER-STATUS.md** — System overview

---

## 🚀 QUICK START (On Your Mac)

### Step 1: Clone the evidence vault
```bash
cd ~
git clone https://github.com/stpetepower-afk/hallelujah-one-evidence-vault.git hallelujah-one
cd hallelujah-one
```

### Step 2: Create directories
```bash
mkdir -p ~/hallelujah-one/{evidence,logs,evidence/rim-scores,backups,knowledge-vault,agents}
```

### Step 3: Make scripts executable
```bash
chmod +x automation/*.sh
```

### Step 4: Test the daily evolution script
```bash
# Make sure Ollama is running in another terminal
ollama serve

# In your main terminal:
bash automation/daily-evolution.sh
```

**Expected output:**
- System metrics (Ollama status, model list)
- AI-generated insights from qwen2.5-coder:7b
- Report saved to `~/hallelujah-one/evidence/daily-report-YYYY-MM-DD.md`

---

## ⏰ SCHEDULE FOR AUTOMATED RUNS (macOS launchd)

### Option A: Daily Report at 9 AM

1. **Create the plist file:**
   ```bash
   cat > ~/Library/LaunchAgents/com.hallelujah.daily-evolution.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.hallelujah.daily-evolution</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>/Users/[YOUR-USERNAME]/hallelujah-one/automation/daily-evolution.sh</string>
    </array>
    <key>StartCalendarInterval</key>
    <dict>
        <key>Hour</key>
        <integer>9</integer>
        <key>Minute</key>
        <integer>0</integer>
    </dict>
    <key>StandardErrorPath</key>
    <string>/Users/[YOUR-USERNAME]/hallelujah-one/logs/daily-evolution.err</string>
    <key>StandardOutPath</key>
    <string>/Users/[YOUR-USERNAME]/hallelujah-one/logs/daily-evolution.out</string>
</dict>
</plist>
EOF
   ```

   **⚠️ REPLACE `[YOUR-USERNAME]`** with your actual macOS username (e.g., `larry`).

2. **Load it:**
   ```bash
   launchctl load ~/Library/LaunchAgents/com.hallelujah.daily-evolution.plist
   ```

3. **Verify it loaded:**
   ```bash
   launchctl list | grep hallelujah
   ```
   Should show: `com.hallelujah.daily-evolution`

4. **Check logs:**
   ```bash
   tail -f ~/hallelujah-one/logs/daily-evolution.out
   ```

### Option B: Hourly RIM Score Check

Same process, but:
- Copy `automation/rim-score-hourly.sh` instead of daily-evolution.sh
- Create `com.hallelujah.rim-score-hourly.plist`
- Set `<integer>*</integer>` in StartCalendarInterval for "every hour"

### Option C: Weekly Backup

Create `com.hallelujah.weekly-backup.plist` that runs Sundays at 2 AM:
```xml
<key>StartCalendarInterval</key>
<dict>
    <key>Hour</key>
    <integer>2</integer>
    <key>Minute</key>
    <integer>0</integer>
    <key>Weekday</key>
    <integer>0</integer>  <!-- 0 = Sunday -->
</dict>
```

---

## 🔧 TROUBLESHOOTING

### "Ollama daemon is NOT running"
```bash
# Start Ollama in another terminal:
ollama serve

# Then test:
bash automation/ollama-monitor.sh
```

### "Unable to list models"
Make sure you've installed the core model:
```bash
# Run the one-click setup:
bash automation/one-click-setup.sh

# Or manually install:
ollama pull qwen2.5-coder:7b
```

### "HEOS is not running" (for rim-score-hourly.sh)
This is optional. Start HEOS locally if you want RIM tracking:
```bash
cd ~/HALLELUJAH-AI-ENTERPRISE
npm run dev
```

### Script didn't run at scheduled time
1. **Check it's loaded:**
   ```bash
   launchctl list | grep hallelujah
   ```

2. **Check the error log:**
   ```bash
   cat ~/hallelujah-one/logs/daily-evolution.err
   ```

3. **Manual test:**
   ```bash
   /bin/bash ~/hallelujah-one/automation/daily-evolution.sh
   ```
   Should work without errors.

4. **Reload it:**
   ```bash
   launchctl unload ~/Library/LaunchAgents/com.hallelujah.daily-evolution.plist
   launchctl load ~/Library/LaunchAgents/com.hallelujah.daily-evolution.plist
   ```

---

## 📁 DIRECTORY STRUCTURE

```
~/hallelujah-one/
├── automation/              # All scripts live here
│   ├── daily-evolution.sh   # Main report generator
│   ├── ollama-monitor.sh    # Health check
│   ├── rim-score-hourly.sh  # HEOS integration
│   ├── backup-knowledge.sh  # Backup vault
│   ├── compare-models.sh    # Benchmark models
│   ├── one-click-setup.sh   # Auto-install
│   ├── .env.example         # Config template
│   └── README.md            # Script docs
├── docs/
│   ├── SECURITY-ROTATION.md # Credential rotation guide
│   └── MASTER-STATUS.md     # System overview
├── evidence/                # Daily reports
│   ├── daily-report-*.md    # Generated daily
│   ├── daily-reports.md     # Log of all reports
│   └── rim-scores/          # RIM score logs
├── logs/                    # Script output logs
│   ├── daily-evolution.out  # Scheduled run output
│   └── daily-evolution.err  # Scheduled run errors
├── backups/                 # Knowledge vault backups
│   └── knowledge-vault-*.tar.gz
├── knowledge-vault/         # Your notes & learnings
├── agents/                  # Agent prompts (future)
├── AUTOMATION-SETUP.md      # This file
├── README.md                # Project overview
└── .git/                    # Git repository
```

---

## 🎯 WHAT TO DO NEXT

### Today
1. ✅ Clone the repo (Step 1 above)
2. ✅ Run daily-evolution.sh manually to test
3. ✅ Set up launchd for 9 AM runs

### This Week
1. Let the reports run for 3-5 days
2. Review the insights — are they useful?
3. Add notes to the "Human Notes" section of each report
4. Refine the prompt in daily-evolution.sh if needed

### Next Week
1. Set up rim-score-hourly.sh if you want HEOS integration
2. Add weekly backup job to launchd
3. Start building your knowledge vault with learnings

---

## 📞 QUESTIONS?

- **Automation scripts:** See `automation/README.md`
- **Security & credentials:** See `docs/SECURITY-ROTATION.md`
- **System status:** See `docs/MASTER-STATUS.md`
- **Ollama setup:** See your `HALLELUJAH-AI-ENTERPRISE` repo HANDOFF.md

---

## ✅ VERIFICATION CHECKLIST

- [ ] Cloned hallelujah-one (or hallelujah-one-evidence-vault)
- [ ] Created all directories (evidence, logs, knowledge-vault, etc.)
- [ ] Made scripts executable (`chmod +x`)
- [ ] Ran daily-evolution.sh manually — produced a report
- [ ] Ollama is running and responsive
- [ ] launchd plist created with correct username
- [ ] launchd plist loaded (`launchctl load`)
- [ ] launchd job appears in `launchctl list`
- [ ] At least one scheduled report generated (check logs at 9 AM)

---

**🎉 You're now at 99/99. Hallelujah ONE™ is live and self-evolving.**
