# Vercel Deployment Guide - Turf Booking Frontend

## 🚀 Quick Deployment Steps

### Option 1: Deploy via Vercel CLI (Recommended)

1. **Install Vercel CLI**:
```bash
npm install -g vercel
```

2. **Login to Vercel**:
```bash
vercel login
```

3. **Deploy**:
```bash
# From the frontend directory
cd C:/freelance/turf-booking-app/frontend
vercel
```

4. **Deploy to Production**:
```bash
vercel --prod
```

---

### Option 2: Deploy via Vercel Dashboard (Easiest)

1. **Push to GitHub**:
   - Commit all your changes
   - Push to your GitHub repository

2. **Go to Vercel**:
   - Visit [vercel.com](https://vercel.com)
   - Sign in with GitHub

3. **Import Project**:
   - Click "Add New Project"
   - Select your `turf-booking-frontend` repository
   - Click "Import"

4. **Configure Project**:
   - **Framework Preset**: Vite
   - **Build Command**: `pnpm run build`
   - **Output Directory**: `dist`
   - **Install Command**: `pnpm install`

5. **Add Environment Variables** (IMPORTANT):
   ```
   VITE_API_URL=https://turf-booking-system-backend.onrender.com/api/v1
   VITE_APP_URL=https://your-app-name.vercel.app
   VITE_SSL_STORE_ID=testbox
   VITE_ENABLE_DEVTOOLS=false
   ```

6. **Click "Deploy"**

---

## 📋 Pre-Deployment Checklist

### ✅ Before You Deploy

- [ ] All environment variables ready
- [ ] Backend API is deployed and working
- [ ] Production API URL is correct
- [ ] All features tested locally
- [ ] Build runs successfully (`pnpm run build`)
- [ ] Preview build tested (`pnpm run preview`)

---

## 🔧 Configuration Files

All necessary configuration files are already set up:

- ✅ `vercel.json` - Vercel configuration
- ✅ `package.json` - Build scripts configured
- ✅ `vite.config.ts` - Build settings optimized
- ✅ `.gitignore` - Proper exclusions

---

## 🌐 Environment Variables

### Development (.env.local)
```bash
VITE_API_URL=http://localhost:9000/api/v1
VITE_APP_URL=http://localhost:5173
VITE_SSL_STORE_ID=testbox
VITE_ENABLE_DEVTOOLS=true
```

### Production (Vercel Dashboard)
```bash
VITE_API_URL=https://turf-booking-system-backend.onrender.com/api/v1
VITE_APP_URL=https://your-app-name.vercel.app
VITE_SSL_STORE_ID=your-production-ssl-store-id
VITE_ENABLE_DEVTOOLS=false
```

**⚠️ IMPORTANT**: 
- Replace `your-app-name.vercel.app` with your actual Vercel URL
- Update `VITE_SSL_STORE_ID` with your production SSL Store ID
- Set `VITE_ENABLE_DEVTOOLS=false` for production

---

## 🔒 Security Notes

### What to Add to Environment Variables (Vercel Dashboard):
1. Go to your project settings
2. Navigate to "Environment Variables"
3. Add each variable above
4. Make sure they're set for "Production" environment

### What NOT to Commit:
- ❌ `.env.local` (already in .gitignore)
- ❌ `.env.production` (if you create one)
- ❌ API keys or secrets
- ❌ `node_modules/`
- ❌ `dist/`

---

## 📦 Build Settings

### Vercel will automatically use:
- **Framework**: Vite (auto-detected)
- **Build Command**: `pnpm run build` or `npm run build`
- **Output Directory**: `dist`
- **Install Command**: `pnpm install` or `npm install`
- **Node Version**: 18.x (recommended)

---

## 🔄 Automatic Deployments

Once connected to GitHub, Vercel will:
- ✅ Auto-deploy on every push to `main`/`master` branch
- ✅ Create preview deployments for pull requests
- ✅ Run builds and check for errors
- ✅ Show deployment status in GitHub

---

## 🐛 Troubleshooting

### Build Fails
**Problem**: Build fails on Vercel
**Solution**:
1. Check build logs in Vercel dashboard
2. Run `pnpm run build` locally to see errors
3. Make sure all TypeScript errors are fixed
4. Check if all dependencies are in `package.json`

### Environment Variables Not Working
**Problem**: API calls fail
**Solution**:
1. Verify environment variables in Vercel dashboard
2. Make sure they start with `VITE_` prefix
3. Redeploy after adding/changing variables

### CORS Errors
**Problem**: API requests blocked
**Solution**:
1. Add your Vercel URL to backend CORS whitelist
2. Update backend to allow: `https://your-app-name.vercel.app`

### Routing Issues (404 on Refresh)
**Problem**: 404 error when refreshing routes
**Solution**: Already handled! The `vercel.json` file has SPA routing configured.

---

## 📊 Post-Deployment

### After Successful Deployment:

1. **Test Your Application**:
   - Visit your Vercel URL
   - Test all major features:
     - [ ] User registration/login
     - [ ] Browse turfs
     - [ ] Book a turf
     - [ ] Payment flow
     - [ ] User dashboard
     - [ ] Admin/Manager dashboards

2. **Update Backend CORS**:
   Add your Vercel URL to backend allowed origins:
   ```javascript
   // In your backend
   cors({
     origin: [
       'http://localhost:5173',
       'https://your-app-name.vercel.app' // Add this
     ]
   })
   ```

3. **Set Custom Domain** (Optional):
   - Go to Project Settings → Domains
   - Add your custom domain
   - Update DNS records as instructed

4. **Monitor Performance**:
   - Check Vercel Analytics
   - Monitor error logs
   - Track deployment history

---

## 🚀 Deployment Commands Quick Reference

```bash
# Install Vercel CLI
npm install -g vercel

# Login
vercel login

# Deploy to preview
vercel

# Deploy to production
vercel --prod

# Check deployment status
vercel ls

# View deployment logs
vercel logs [deployment-url]

# Remove deployment
vercel rm [deployment-name]
```

---

## 🌟 Optimization Tips

### For Better Performance:

1. **Enable Vercel Analytics**:
   - Go to project settings
   - Enable "Analytics"
   - Track user behavior and performance

2. **Set Up Monitoring**:
   - Enable error tracking
   - Monitor API response times
   - Track Core Web Vitals

3. **Configure Caching**:
   Already optimized in `vercel.json`:
   - Static assets cached for 1 year
   - HTML cached for 1 hour
   - API routes not cached

---

## 📱 Progressive Web App (PWA)

Want to make it a PWA? Here's how:

1. Add `vite-plugin-pwa`:
```bash
pnpm add -D vite-plugin-pwa
```

2. Update `vite.config.ts`:
```typescript
import { VitePWA } from 'vite-plugin-pwa'

export default defineConfig({
  plugins: [
    react(),
    VitePWA({
      registerType: 'autoUpdate',
      manifest: {
        name: 'Turf Booking App',
        short_name: 'TurfBook',
        description: 'Book your favorite turf',
        theme_color: '#16a34a',
      }
    })
  ]
})
```

---

## 🎉 Success!

Once deployed, your app will be available at:
- **Preview**: `https://your-repo-name-git-branch.vercel.app`
- **Production**: `https://your-app-name.vercel.app`

Share your deployment URL and start getting users! 🚀

---

## 📞 Need Help?

- Vercel Docs: https://vercel.com/docs
- Vite Deployment: https://vitejs.dev/guide/static-deploy.html
- Contact: Check Vercel support or Discord community

---

**Happy Deploying! 🎊**
