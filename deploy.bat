@echo off
echo === TowTruck24 Auto Deploy ===
echo.

cd /d "%~dp0"

echo [1/6] Initializing git...
git init
git config user.email "deploy@deploy.com"
git config user.name "deploy"

echo [2/6] Adding files...
git add -A

echo [3/6] Committing...
git commit -m "TowTruck24 demo site"

echo [4/6] Setting remote...
git remote remove origin 2>nul
git remote add origin https://github.com/annashestakova/towtruck24-demo.git
git branch -M main

echo [5/6] Pushing to GitHub...
git push -u origin main --force

echo.
echo [6/6] Installing Vercel CLI and deploying...
call npm install -g vercel
call npx vercel --prod --yes

echo.
echo === DONE! Check the URL above ===
pause
