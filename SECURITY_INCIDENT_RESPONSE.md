# 🚨 SECURITY INCIDENT RESPONSE - Service Role Key Exposure

**Date**: January 5, 2026  
**Severity**: CRITICAL  
**Status**: MITIGATED

## What Happened

Your Supabase **Service Role Key** was accidentally committed to the public GitHub repository `LWENA27/techwareafricaadmin` and detected by:
- GitHub Secret Scanning
- GitGuardian Security Monitoring

## Immediate Actions Taken

✅ **Step 1**: Removed service role key from `lib/core/constants/app_constants.dart`  
✅ **Step 2**: Verified key was not used anywhere in the application  
✅ **Step 3**: Created `.env.example` template for secure credential management  

## CRITICAL: Actions You MUST Take Now

### 🔴 Priority 1: Rotate Your Supabase Service Role Key

1. **Go to Supabase Dashboard**: https://supabase.com/dashboard/project/kzjgdeqfmxkmpmadtbpb/settings/api

2. **Generate New Service Role Key**:
   - Under "Project API keys" section
   - Find the "service_role" key (labeled "secret")
   - Click "Generate new key" or "Rotate key"
   - Copy the NEW key immediately

3. **Update Any Backend Services**:
   - If you have any backend services using the old key, update them NOW
   - This admin app doesn't use it, but check other projects

4. **Revoke the Old Key**:
   - Supabase should automatically revoke the old key when you rotate
   - Verify the old key no longer works

### 🟡 Priority 2: Clean Git History

The exposed key is still in your Git history. You need to remove it:

```bash
# Option A: Use git-filter-repo (recommended)
# Install: pip install git-filter-repo
git filter-repo --path lib/core/constants/app_constants.dart --invert-paths

# Option B: Use BFG Repo-Cleaner
# Download from: https://rtyley.github.io/bfg-repo-cleaner/
java -jar bfg.jar --replace-text passwords.txt

# Option C: Nuclear option - Delete and recreate repo
# Only if you can afford to lose commit history
```

### 🟢 Priority 3: Commit Current Fixes

```bash
# Stage the security fixes
git add lib/core/constants/app_constants.dart
git add .env.example
git add SECURITY_INCIDENT_RESPONSE.md

# Commit with clear message
git commit -m "🔒 SECURITY: Remove exposed service role key

- Removed hardcoded service role key from app_constants.dart
- Added .env.example template for secure credential management
- Updated documentation on proper secret handling

Ref: GitHub Security Alert + GitGuardian notification
Date: 2026-01-05"

# Push to GitHub
git push origin main --force  # Use --force if you cleaned history
```

### 🔵 Priority 4: Mark Alerts as Resolved

1. **GitHub**: 
   - Go to repository > Security tab > Secret scanning alerts
   - Mark the alert as "Revoked" (after you rotate the key)

2. **GitGuardian**:
   - Follow the link in their email
   - Mark as resolved after key rotation

## Understanding the Security Issue

### What is a Service Role Key?

The **service role** key gives **FULL ADMIN ACCESS** to your Supabase database:
- ✅ Bypasses ALL Row Level Security (RLS) policies
- ✅ Can read/write/delete ANY data in ANY table
- ✅ Can create/modify database schema
- ✅ Can access auth.users table with emails and sensitive data

### Why Was This Dangerous?

Anyone with the exposed key could:
1. Read all user emails, phone numbers, and personal data
2. Delete all users and data from your database
3. Modify subscriptions, products, and billing information
4. Create fake admin accounts
5. Access SMS Gateway data and send unauthorized messages
6. Export your entire database

## Proper Secret Management

### ✅ DO: Use Environment Variables

**For Local Development:**
```bash
# Create .env file (already in .gitignore)
echo "SUPABASE_URL=https://kzjgdeqfmxkmpmadtbpb.supabase.co" > .env
echo "SUPABASE_ANON_KEY=your-anon-key" >> .env
```

**For Flutter Build:**
```bash
# Pass secrets at build time
flutter build web --dart-define=SUPABASE_URL=https://... \
                  --dart-define=SUPABASE_ANON_KEY=eyJ...
```

**For Netlify Deployment:**
1. Go to Site settings > Environment variables
2. Add:
   - `SUPABASE_URL` = `https://kzjgdeqfmxkmpmadtbpb.supabase.co`
   - `SUPABASE_ANON_KEY` = `your-anon-key`

### ❌ DON'T: Hardcode Secrets in Code

```dart
// ❌ NEVER DO THIS
static const String secret = 'eyJhbGciOiJIUzI1NiIsInR...';

// ✅ DO THIS INSTEAD
static const String secret = String.fromEnvironment('SECRET_KEY');
```

### Which Keys Are Safe in Client Apps?

| Key Type | Safe in Client? | Purpose |
|----------|----------------|---------|
| **Anon Key** | ✅ YES | Public key for client apps with RLS |
| **Service Role** | ❌ NO | Server-only, bypasses all security |
| **JWT Secret** | ❌ NO | Signs tokens, never expose |

## Security Best Practices Going Forward

### 1. Use RLS Policies (Already Done ✅)

Your app is configured correctly to use:
- Anon key + authentication
- Row Level Security policies
- `is_admin()` helper function

### 2. Enable GitHub Secret Scanning

Already enabled! Keep monitoring alerts.

### 3. Use Pre-Commit Hooks

Install git-secrets to prevent commits with secrets:
```bash
# Install git-secrets
git secrets --install
git secrets --register-aws
git secrets --add 'eyJ[A-Za-z0-9_-]*\.[A-Za-z0-9_-]*\.[A-Za-z0-9_-]*'
```

### 4. Regular Security Audits

- Review API keys quarterly
- Rotate keys after team member changes
- Monitor Supabase logs for suspicious activity

## Monitoring & Verification

### Check if the Old Key Was Used

1. **Supabase Logs**:
   - Dashboard > Logs > API Logs
   - Filter by service_role requests
   - Check for unauthorized IP addresses

2. **Database Audit**:
   ```sql
   -- Check for unexpected data changes
   SELECT * FROM public.global_users 
   WHERE created_at > '2026-01-05' 
   ORDER BY created_at DESC;
   
   -- Check audit logs if you created them
   SELECT * FROM audit_logs 
   WHERE created_at > '2026-01-05'
   ORDER BY created_at DESC;
   ```

### Verify App Still Works

After rotating the key, test:
```bash
# Run your app
flutter run -d web

# Test login
# Test user management
# Test product access display
```

## Questions?

If you need help with any of these steps, let me know and I'll guide you through it.

## References

- [Supabase Security Best Practices](https://supabase.com/docs/guides/platform/going-into-prod#security)
- [GitHub Secret Scanning](https://docs.github.com/en/code-security/secret-scanning)
- [OWASP Secrets Management](https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_CheatSheet.html)
