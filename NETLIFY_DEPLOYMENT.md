# Netlify Deployment Guide

## Overview
This document describes how to deploy the TechWareAfrica Admin application to Netlify with automatic builds from GitHub.

## Prerequisites
- GitHub account with repository access
- Netlify account (free tier is sufficient)
- Flutter SDK installed locally
- Git configured with SSH or HTTPS

## Setup Instructions

### Step 1: Create Netlify Site

1. Go to [https://app.netlify.com](https://app.netlify.com)
2. Click "Add new site" → "Import an existing project"
3. Select GitHub as your Git provider
4. Authorize Netlify to access your GitHub repositories
5. Select the `LWENA27/techwareafricaadmin` repository
6. Select branch: `main`
7. Build command: `flutter build web --release`
8. Publish directory: `build/web`
9. Click "Deploy site"

### Step 2: Configure Environment Variables

In Netlify dashboard:

1. Go to **Site settings** → **Build & deploy** → **Environment**
2. Add the following variables:

```
SUPABASE_URL = https://kzjgdeqfmxkmpmadtbpb.supabase.co
SUPABASE_ANON_KEY = eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imt6amdkZXFmbXhrbXBtYWR0YnBiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDkyOTk3NjQsImV4cCI6MjA2NDg3NTc2NH0.NTEzbvVCQ_vNTJPS5bFPSOm5XNRjUrFpSUPEWQDm434
```

### Step 3: Configure GitHub Secrets

For automated deployments via GitHub Actions:

1. Go to your GitHub repository
2. Navigate to **Settings** → **Secrets and variables** → **Actions**
3. Add the following secrets:

```
NETLIFY_AUTH_TOKEN = [Your Netlify Personal Access Token]
NETLIFY_SITE_ID = [Your Netlify Site ID]
SUPABASE_URL = https://kzjgdeqfmxkmpmadtbpb.supabase.co
SUPABASE_ANON_KEY = eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

#### How to Get Netlify Tokens:

1. **Netlify Auth Token**:
   - Go to [https://app.netlify.com/user/applications](https://app.netlify.com/user/applications)
   - Click "New access token"
   - Copy the generated token

2. **Netlify Site ID**:
   - Go to Site settings
   - Look for "Site ID" (usually displayed at the top)
   - Or in API calls: `https://api.netlify.com/api/v1/sites/YOUR_SITE_ID`

### Step 4: Configure Build Settings

The `netlify.toml` file contains:
- Build command: `flutter build web --release`
- Publish directory: `build/web`
- Redirects for SPA routing
- Security headers
- Caching policies

### Step 5: Deploy

#### Automatic Deployment (Recommended)
- Push to `main` branch
- GitHub Actions workflow triggers automatically
- Workflow builds Flutter web and deploys to Netlify
- Site updates within 2-5 minutes

#### Manual Deployment
```bash
# Build locally
flutter build web --release

# Deploy to Netlify CLI (if installed)
netlify deploy --prod --dir=build/web
```

## Build Configuration

### netlify.toml Details

```toml
[build]
  command = "flutter build web --release"
  publish = "build/web"
```

**Build Process**:
1. Flutter compiles Dart to JavaScript
2. Outputs optimized web files to `build/web`
3. Netlify serves from this directory

### Security Headers

The configuration includes important security headers:
- **X-Frame-Options**: SAMEORIGIN - Prevents clickjacking
- **X-Content-Type-Options**: nosniff - Prevents MIME type sniffing
- **X-XSS-Protection**: 1; mode=block - XSS protection
- **Referrer-Policy**: strict-origin-when-cross-origin - Privacy protection
- **Permissions-Policy**: Disables geolocation, microphone, camera

### Caching Strategy

```
/index.html       → no-cache (always fetch fresh)
/assets/*         → cache 1 year (immutable)
/*.js, /*.css     → cache 1 year (immutable)
```

## Deployment Verification

### Check Deployment Status

1. **Netlify Dashboard**:
   - Go to [https://app.netlify.com/sites/your-site](https://app.netlify.com)
   - Check "Deploys" tab
   - Look for green "Published" status

2. **GitHub Actions**:
   - Go to repository → Actions tab
   - Check workflow run status
   - Review logs if needed

### Test Live Site

1. Visit your Netlify domain (e.g., `https://yoursite.netlify.app`)
2. Test login with Supabase credentials
3. Verify CRUD operations work
4. Check browser console for errors

## Troubleshooting

### Build Fails: "Flutter not found"
- Ensure Flutter SDK is installed on Netlify build environment
- The GitHub Actions workflow handles this with `subosito/flutter-action@v2`

### Build Fails: "Cannot find build_runner"
```bash
# Local fix:
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### Supabase Connection Issues
1. Verify environment variables are set in Netlify
2. Check Supabase project is active
3. Verify RLS policies allow the anon key operations
4. Check browser console for exact error message

### Blank Page on Deploy
1. Check browser developer tools for errors
2. Verify `netlify.toml` routing rules
3. Ensure `build/web` directory exists after build
4. Check Netlify function logs

## Monitoring and Maintenance

### Enable Analytics
1. Netlify dashboard → Site settings → Analytics
2. Enable Netlify Analytics for performance insights
3. Monitor build times and deployment frequency

### Set Up Notifications
1. Site settings → Build & deploy → Deploy notifications
2. Configure Slack/Email notifications for:
   - Deployment failures
   - Build succeeds
   - Deployment reviews

### Scheduled Deployments
Set up periodic redeploys to ensure freshness:
```bash
# Via GitHub Actions (add to workflow)
schedule:
  - cron: '0 0 * * 0'  # Weekly
```

## Rollback Strategy

If a deployment breaks production:

1. **Automatic Rollback** (not available on free tier)
   - Netlify Pro/Business can use rollback button

2. **Manual Rollback**:
   - Push fix to main branch
   - Or deploy from previous commit:
   ```bash
   git checkout <previous-commit>
   git push origin HEAD:main --force
   ```

## Performance Optimization

### Web Optimization Settings
- Flutter builds with `--release` flag (minified, optimized)
- Netlify CDN caches static assets globally
- Gzip compression enabled by default

### Monitoring Metrics
- Build time target: < 3 minutes
- Page load time target: < 2 seconds
- Lighthouse score target: > 90

## Advanced Configuration

### Custom Domain
1. Netlify dashboard → Site settings → Domain management
2. Add your custom domain
3. Configure DNS records with your domain provider
4. Netlify provides free SSL certificate (auto-renews)

### API Redirects (for Supabase)
Already configured in `netlify.toml`:
```toml
[[redirects]]
  from = "/*"
  to = "/index.html"
  status = 200
```

This routes all SPA navigation to `index.html` for proper routing.

## Continuous Improvement

### Weekly Checks
- [ ] Review deployment logs
- [ ] Monitor performance metrics
- [ ] Check error tracking
- [ ] Update dependencies

### Monthly Checks
- [ ] Review security headers
- [ ] Update Flutter SDK
- [ ] Audit Supabase usage
- [ ] Review analytics

---

**Current Site**: https://techwareafricaadmin.netlify.app
**Repository**: https://github.com/LWENA27/techwareafricaadmin
**Supabase Project**: https://kzjgdeqfmxkmpmadtbpb.supabase.co
