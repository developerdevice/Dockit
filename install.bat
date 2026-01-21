@echo off
REM dockit - Global installation script for Windows
REM Installs dockit as a globally available command

echo Installing dockit globally...

REM Check if pip is available
where pip3 >nul 2>nul
if errorlevel 1 (
    echo Error: pip3 is not found
    echo Please install Python 3.9+ from https://www.python.org
    echo Make sure to check "Add Python to PATH" during installation
    exit /b 1
)

REM Install from PyPI (when available) or from current directory
if "%1"=="" (
    echo Installing latest version from PyPI...
    pip3 install dockit
) else (
    echo Installing from %1...
    pip3 install "%1"
)

REM Verify installation
where dockit >nul 2>nul
if errorlevel 0 (
    echo.
    echo [OK] dockit installed successfully!
    echo.
    echo Usage: dockit --help
    exit /b 0
) else (
    echo.
    echo [NOTE] Installation completed
    echo.
    echo dockit should now be available in your terminal
    echo Try closing and reopening your terminal, or:
    echo   pip3 show dockit
    exit /b 0
)
