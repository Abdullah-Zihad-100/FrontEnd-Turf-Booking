# 🚀 Quick Vercel Deployment - 5 Minutes

## Option 1: Automated Deployment (Easiest - Use This!)

### Step 1: Run the Deployment Script
**For Windows (You're using this):**
```bash
# Open Git Bash or PowerShell in the frontend folder
cd C:/freelance/turf-booking-app/frontend
./deploy.bat
```

**For Mac/Linux:**
```bash
chmod +x deploy.sh
./deploy.sh
```

The script will:
- ✅ Check if Vercel CLI is installed (installs if needed)
- ✅ Login to Vercel (if not logged in)
- ✅ Build your project
- ✅ Ask if you want preview or production
- ✅ Deploy automatically

---

## Option 2: Manual Deployment via GitHub (Recommended for Production)

### Step 1: Push to GitHub (2 minutes)
```bash
cd C:/freelance/turf-booking-app/frontend
git add .
git commit -m "Ready for deployment"
git push origin master
```

### Step 2: Import to Vercel (1 minute)
1. Go to **[vercel.com/new](https://vercel.com/new)**
2. Click "Import Git Repository"
3. Select `turf-booking-frontend`
4. Click "Import"

### Step 3: Configure Settings (1 minute)
**Vercel will auto-detect most settings, just verify:**
- Framework Preset: **Vite** ✅ (auto-detected)
- Build Command: **pnpm run build** ✅
- Output Directory: **dist** ✅
- Install Command: **pnpm install** ✅

### Step 4: Add Environment Variables (1 minute)
Click "Environment Variables" and add:

| Name | Value | Environment |
|------|-------|-------------|
| `VITE_API_URL` | `https://turf-booking-system-backend.onrender.com/api/v1` | Production |
| `VITE_APP_URL` | Leave blank (Vercel auto-fills) | Production |
| `VITE_SSL_STORE_ID` | `testbox` or your production ID | Production |
| `VITE_ENABLE_DEVTOOLS` | `false` | Production |

### Step 5: Deploy! 🚀
Click "Deploy" and wait 2-3 minutes.

---

## Option 3: Command Line (Advanced)

### Install Vercel CLI
```bash
npm install -g vercel
```

### Login
```bash
vercel login
```

### Deploy Preview
```bash
cd C:/freelance/turf-booking-app/frontend
vercel
```

### Deploy Production
```bash
vercel --prod
```

---

## 🎯 After Deployment

### 1. Get Your URL
After deployment, you'll get a URL like:
```
https://turf-booking-frontend-xyz123.vercel.app
```

### 2. Test Your App
Visit your Vercel URL and test:
- [ ] Can you browse turfs?
- [ ] Can you register/login?
- [ ] Can you book a turf?
- [ ] Does payment work?
- [ ] Do dashboards load?

### 3. Update Backend CORS
**IMPORTANT**: Add your Vercel URL to backend allowed origins!

In your backend code, find the CORS configuration and add:
```javascript
cors({
  origin: [
    'http://localhost:5173',
    'https://your-vercel-url.vercel.app'  // ← Add this
  ]
})
```

Then redeploy your backend.

### 4. Set Custom Domain (Optional)
1. Go to Project Settings → Domains
2. Add your domain (e.g., `turfbooking.com`)
3. Follow DNS instructions
4. Wait for SSL certificate (auto-generated)

---

## ⚡ Quick Commands Reference

```bash
# Deploy to preview
vercel

# Deploy to production
vercel --prod

# Check who you're logged in as
vercel whoami

# List all deployments
vercel ls

# View logs
vercel logs

# Open project in dashboard
vercel open
```

---

## 🐛 Common Issues & Fixes

### Issue: "Build Failed"
**Solution:**
```bash
# Test build locally first
pnpm run build

# Fix any errors shown
# Then try deploying again
```

### Issue: "API calls not working"
**Solution:**
1. Check environment variables in Vercel dashboard
2. Make sure `VITE_API_URL` is correct
3. Verify backend CORS includes your Vercel URL

### Issue: "404 on page refresh"
**Solution:** Already fixed! The `vercel.json` handles SPA routing.

### Issue: "Environment variables not loading"
**Solution:**
1. Variables must start with `VITE_`
2. Redeploy after adding variables
3. Check they're set for correct environment (Production/Preview)

---

## 📊 Monitoring Your App

### Vercel Dashboard
Access at: `vercel.com/dashboard`

You can:
- ✅ View deployment logs
- ✅ See real-time analytics
- ✅ Monitor performance
- ✅ Check build history
- ✅ Manage domains
- ✅ Configure environment variables

---

## 🎉 You're Done!

Your app is now live at:
```
https://your-app-name.vercel.app
```

**Automatic Deployments Enabled:**
- Every push to `master` = new production deployment
- Every PR = preview deployment
- Instant rollback if needed

---

## 🆘 Need Help?

**Deployment failing?** Check:
1. Build logs in Vercel dashboard
2. Environment variables are set correctly
3. Backend API is running
4. CORS is configured

**Still stuck?**
- Vercel Docs: https://vercel.com/docs
- Vercel Discord: https://vercel.com/discord
- Check `VERCEL_DEPLOYMENT_GUIDE.md` for detailed info

---

**Happy Deploying! 🚀**

Your app is production-ready and waiting to serve users!
