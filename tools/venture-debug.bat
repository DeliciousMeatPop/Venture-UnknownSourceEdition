@echo off
rem Launches venture.exe from this folder with GPU breadcrumb diagnostics on.
rem Put this file next to venture.exe, double-click it, and reproduce the crash.
cd /d "%~dp0"

if not exist "venture.exe" (
    echo venture.exe not found in %~dp0
    echo Put this file in the same folder as venture.exe.
    pause
    exit /b 1
)

set VENTURE_VULKAN_BREADCRUMBS=1
set VENTURE_VULKAN_BREADCRUMB_DIR=%~dp0breadcrumbs
if not exist "%VENTURE_VULKAN_BREADCRUMB_DIR%" mkdir "%VENTURE_VULKAN_BREADCRUMB_DIR%"

echo Starting Venture with breadcrumbs enabled...
echo Dumps will go to: %VENTURE_VULKAN_BREADCRUMB_DIR%
venture.exe %*

echo.
echo Venture exited. Send the log plus the "breadcrumbs" folder next to this file.
pause
