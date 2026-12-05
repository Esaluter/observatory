@echo off
setlocal
cd /d "%~dp0" || exit /b 1

call npm.cmd run build || exit /b 1
if /i "%~1"=="--publish" (
  call npm.cmd run publish:gh-pages || exit /b 1
) else (
  call npm.cmd run publish:gh-pages -- --dry-run || exit /b 1
  echo Build verified. To publish it, run npm.cmd run publish:gh-pages.
)
