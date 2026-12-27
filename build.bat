@echo off
pyinstaller --noconfirm spotter.spec
if errorlevel 1 exit /b %errorlevel%
if not exist "dist\spotter.exe" (
    echo Expected dist\spotter.exe was not created.
    exit /b 1
)
if exist "build\spotter" rmdir /s /q "build\spotter"
if exist "dist\spotter" rmdir /s /q "dist\spotter"
echo Built dist\spotter.exe
