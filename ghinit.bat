@echo off
setlocal

:: Check if gh exists
where gh >nul 2>nul
if errorlevel 1 (
    echo GitHub CLI not found.
    exit /b 1
)

:: Check if git exists
where git >nul 2>nul
if errorlevel 1 (
    echo Git not found.
    exit /b 1
)

:: Get repo name
if "%~1"=="" (
    echo Usage: ghinit repo-name [--public]
    exit /b 1
)

set "REPO_NAME=%~1"
set "VISIBILITY=--private"
if "%~2"=="--public" set "VISIBILITY=--public"

:: Exit early if .git exists
if exist .git (
    echo Git repo already exists. Exiting.
    exit /b 0
)

:: Init, commit, push
git init
git add .
git commit -m "Initial commit"
gh repo create %REPO_NAME% %VISIBILITY% --source=. --remote=origin --push --confirm

endlocal
