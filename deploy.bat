@echo off
REM Turf Booking Frontend - Vercel Deployment Script (Windows)

echo ============================================
echo 🚀 Turf Booking Frontend - Vercel Deployment
echo ============================================
echo.

REM Check if vercel CLI is installed
where vercel >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Vercel CLI is not installed.
    echo 📦 Installing Vercel CLI...
    call npm install -g vercel
    if %ERRORLEVEL% NEQ 0 (
        echo ❌ Failed to install Vercel CLI
        pause
        exit /b 1
    )
    echo ✅ Vercel CLI installed successfully!
    echo.
)

REM Check if logged in to Vercel
echo 🔐 Checking Vercel authentication...
vercel whoami >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Not logged in to Vercel
    echo 🔑 Please login to Vercel...
    call vercel login
    if %ERRORLEVEL% NEQ 0 (
        echo ❌ Failed to login to Vercel
        pause
        exit /b 1
    )
)

echo ✅ Logged in to Vercel
echo.

REM Run build to check for errors
echo 🔨 Building project...
call pnpm run build

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Build failed! Please fix errors before deploying.
    pause
    exit /b 1
)

echo ✅ Build successful!
echo.

REM Ask deployment type
echo 📦 Choose deployment type:
echo   1^) Preview ^(development^)
echo   2^) Production
echo.
set /p choice="Enter choice (1 or 2): "

if "%choice%"=="1" (
    echo 🚀 Deploying to preview...
    call vercel
) else if "%choice%"=="2" (
    echo 🚀 Deploying to production...
    call vercel --prod
) else (
    echo ❌ Invalid choice
    pause
    exit /b 1
)

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ Deployment successful! 🎉
    echo.
    echo 📝 Next steps:
    echo   1. Test your deployment
    echo   2. Check Vercel dashboard for URL
    echo   3. Update backend CORS with your Vercel URL
    echo   4. Monitor logs for any issues
) else (
    echo.
    echo ❌ Deployment failed!
    echo Check the logs above for errors.
)

pause
