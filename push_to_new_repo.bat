@echo off
echo ==============================================
echo MIGRATING PROJECT TO NEW GITHUB REPOSITORY...
echo ==============================================
echo.

echo [1/4] Changing Git remote URL to the new repository...
git remote set-url origin https://github.com/ranjana844/helmet-detiction.git
if %ERRORLEVEL% NEQ 0 (
    echo Remote 'origin' not found, adding it...
    git remote add origin https://github.com/ranjana844/helmet-detiction.git
)

echo [2/4] Staging all files...
git add .

echo [3/4] Committing changes...
git commit -m "chore: migrate full project to new repository"

echo [4/4] Pushing to new repository...
git push -u origin main

echo.
echo ==============================================
echo MIGRATION COMPLETE!
echo ==============================================
pause
