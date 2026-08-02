# 🔒 SECURITY: Credential & Database Rotation

**Last Updated:** 2026-08-02

---

## 🚨 CRITICAL: Database Credential Exposure

### What Happened
- The `DATABASE_URL` (Neon PostgreSQL connection string including password) was **pasted into a chat conversation** on 2026-07-30
- This credential gives full database access to HALLELUJAH-AI-ENTERPRISE's production data
- **Action Required: IMMEDIATE PASSWORD ROTATION**

### Immediate Steps (Do This Now)

1. **Go to Neon Console:**
   - https://console.neon.tech
   - Find your Hallelujah project

2. **Reset the database password:**
   - Select the project → Databases → default database
   - Click "Settings" → "Reset password"
   - Or create a new database branch (safer, keeps current one running)

3. **Get the new connection string** and update locally:
   ```bash
   # Edit your local .env
   vim ~/.env  # or nano, vi, your editor
   DATABASE_URL=postgresql://user:NEW_PASSWORD@host/db
   ```

4. **Verify it works:**
   ```bash
   npm run migrate  # This should succeed with new credentials
   ```

5. **Re-deploy to Netlify:**
   ```bash
   # Update Netlify environment variable
   # Option A: Via web console → https://app.netlify.com → Site settings → Build & deploy → Environment
   # Option B: Via CLI
   npx netlify-cli env:set DATABASE_URL "postgresql://user:NEW_PASSWORD@host/db" --scope production
   
   # Then deploy
   npx netlify-cli deploy --prod
   ```

6. **Verify production is live with new creds:**
   ```bash
   curl https://hallelujah-heos.netlify.app/me  # Should 401, not crash
   ```

---

## 📋 Credential Rotation Schedule

| Secret | Rotation Interval | Next Rotation | Notes |
|--------|-------------------|---------------|-------|
| Database password | 90 days | 2026-11-02 (after reset) | Neon console |
| JWT secret | 180 days | 2027-02-02 | In `.env` as JWT_SECRET_KEY |
| API keys (OpenAI/NVIDIA) | 90 days | On expiration | Check provider's dashboard |
| GitHub PAT | 90 days | On expiration | Settings → Developer settings |

---

## 🔍 Audit Steps

### Check Neon logs for unauthorized access
```bash
# Go to: https://console.neon.tech → Project → Monitoring
# Look for:
# - Connections from unknown IPs
# - Failed authentication attempts after 2026-07-30 11:00 UTC
# - Any queries you don't recognize
```

### Check Netlify deployment history
```bash
# Go to: https://app.netlify.com → Site settings → Deploys
# Verify last deploy was by you, with your credentials
```

### Check git logs for any committed secrets
```bash
git log -p --all -S "postgresql://" | head -50  # Search for exposed DB URLs
git log -p --all -S "sk-" | head -50            # Search for exposed API keys
```

---

## 🛡️ Prevention Going Forward

### Never paste secrets in chat

❌ **Bad:**
```
DATABASE_URL=postgresql://user:correct-horse-battery@neon.tech/db
```

✅ **Good:**
```
DATABASE_URL=postgresql://user:***@neon.tech/db
# OR
DATABASE_URL=postgresql://[redacted]@neon.tech/db
```

### Use environment-specific files
```bash
# Never commit these:
.env              # Local secrets
.env.production   # Production secrets
.env.staging      # Staging secrets

# Do commit this template:
.env.example
```

### Enable 2FA everywhere
- GitHub account: Settings → Security → 2FA
- Neon account: Account → Security → 2FA
- Netlify account: Account settings → Two-factor authentication

### Review collaborator access
```bash
# GitHub collaborators
gh repo view stpetepower-afk/HALLELUJAH-AI-ENTERPRISE --json collaborators

# Neon project members
# Go to: https://console.neon.tech → Project → Sharing & Access
```

---

## 📞 If You Suspect Unauthorized Access

1. **Immediately rotate credentials** (steps above)
2. **Check database audit logs** for unexpected queries
3. **Review Netlify logs** for unexpected deployments
4. **Enable database backups** (Neon's branch feature does this automatically)
5. **Notify team members** if this is a shared project

---

## ✅ Verification Checklist

After rotating:
- [ ] Old password no longer works
- [ ] New password works locally (`npm run migrate` succeeds)
- [ ] Netlify environment variable updated
- [ ] Production re-deployed (`npx netlify-cli deploy --prod`)
- [ ] Neon logs show no suspicious activity
- [ ] Netlify shows green deployment status
- [ ] Can log in to app at https://hallelujah-heos.netlify.app
