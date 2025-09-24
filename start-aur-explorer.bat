@echo off
echo Starting AUR Blockchain Explorer...
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

REM Check if npm is available
npm --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: npm is not available
    pause
    exit /b 1
)

REM Navigate to project directory
cd /d "%~dp0"

REM Check if package.json exists
if not exist "package.json" (
    echo ERROR: package.json not found. Make sure you're in the correct directory.
    pause
    exit /b 1
)

REM Check if node_modules exists, if not install dependencies
if not exist "node_modules" (
    echo Installing dependencies...
    npm install
    if errorlevel 1 (
        echo ERROR: Failed to install dependencies
        pause
        exit /b 1
    )
)

REM Check if .next build exists, if not build the project
if not exist ".next" (
    echo Building the project...
    npm run build
    if errorlevel 1 (
        echo ERROR: Failed to build the project
        pause
        exit /b 1
    )
)

REM Start the production server
echo.
echo Starting AUR Blockchain Explorer on http://localhost:3000
echo Press Ctrl+C to stop the server
echo.
npm run start

