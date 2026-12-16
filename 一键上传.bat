@echo off
chcp 65001 >nul
setlocal
title Iriscope 1.0 - one-click GitHub upload

rem Ignore any system/user proxy settings that may point to a closed local proxy.
set "HTTP_PROXY="
set "HTTPS_PROXY="
set "ALL_PROXY="
set "http_proxy="
set "https_proxy="
set "all_proxy="
set "GIT_HTTP_PROXY="
set "GIT_HTTPS_PROXY="
git config --global http.proxy "" >nul 2>&1
git config --global https.proxy "" >nul 2>&1

set "GH=C:\Users\Hachysu\WorkBuddy\2026-12-16-23-26-36\tools\bin\gh.exe"
set "REPO_DIR=C:\Users\Hachysu\WorkBuddy\2026-12-16-23-26-36\Iriscope-GitHub"
set "OWNER=Hachysu"
set "REPO=iriscope"
set "TAG=v1.0"

echo.
echo ============================================================
echo   Iriscope 1.0 - GitHub upload
echo ============================================================
echo.
echo This script will:
echo   1. Open your browser to authorize GitHub (ONE time)
echo   2. Create public repo %OWNER%/%REPO%
echo   3. Push the landing page + docs
echo   4. Enable GitHub Pages
echo   5. Create release %TAG% and upload VST3 / CLAP / manual / checksums
echo.
echo Press any key to begin...
pause >nul

cd /d "%REPO_DIR%" || goto :fail

echo.
echo [1/6] Checking GitHub authorization...
"%GH%" auth status >nul 2>&1
if %errorlevel%==0 (
  echo       Already authorized. Skipping login.
  goto :auth_ok
)
echo       Not authorized. Opening browser for login.
echo       Choose: GitHub.com -^> HTTPS -^> "Login through web browser"
echo       Follow the prompts (paste the one-time code in browser).
echo.
"%GH%" auth login --hostname github.com --git-protocol https --web
if errorlevel 1 goto :fail
:auth_ok

echo.
echo [2/6] Repository exists check and pushing main branch...
"%GH%" repo view %OWNER%/%REPO% >nul 2>&1
if %errorlevel%==0 (
  echo       Repo exists. Adding remote and pushing.
  git remote remove origin >nul 2>&1
  git remote add origin https://github.com/%OWNER%/%REPO%.git
  git branch -M main
  git -c http.proxy= -c https.proxy= push -u origin main
) else (
  echo       Creating new public repo and pushing.
  "%GH%" repo create %OWNER%/%REPO% --public --source=. --remote=origin
  if errorlevel 1 goto :fail
  git remote set-url origin https://github.com/%OWNER%/%REPO%.git
  git branch -M main
  git -c http.proxy= -c https.proxy= push -u origin main
)
if errorlevel 1 goto :fail

echo.
echo [3/6] Enabling GitHub Pages (main branch, root folder)...
"%GH%" api -X POST "repos/%OWNER%/%REPO%/pages" -f "build_type=legacy" -f "source[branch]=main" -f "source[path]=/" >nul 2>&1
if errorlevel 1 (
  "%GH%" api -X PUT "repos/%OWNER%/%REPO%/pages" -f "build_type=legacy" -f "source[branch]=main" -f "source[path]=/" >nul 2>&1
)
if errorlevel 1 echo       Pages setup returned a warning - set it manually in Settings ^> Pages if needed.

echo.
echo [4/6] Creating tag %TAG%...
git tag %TAG% >nul 2>&1
git -c http.proxy= -c https.proxy= push origin %TAG%
if errorlevel 1 goto :fail

echo.
echo [5/6] Creating release %TAG% and uploading assets...
"%GH%" release create %TAG% ^
  "Iriscope.vst3" ^
  "Iriscope.clap" ^
  "Iriscope-Manual-1.0.pdf" ^
  "SHA256SUMS.txt" ^
  --title "Iriscope 1.0" ^
  --notes-file RELEASE_NOTES.md ^
  --latest
if errorlevel 1 goto :fail

echo.
echo [6/6] Verifying...
"%GH%" release view %TAG%

echo.
echo ============================================================
echo   DONE.
echo   Release:  https://github.com/%OWNER%/%REPO%/releases/tag/%TAG%
echo   Page:     https://%OWNER%.github.io/%REPO%/
echo ============================================================
echo.
echo Press any key to close...
pause >nul
exit /b 0

:fail
echo.
echo [ERROR] Something failed. Screenshot this window and send it back.
echo         You can re-run this script - it is safe to repeat.
pause >nul
exit /b 1
