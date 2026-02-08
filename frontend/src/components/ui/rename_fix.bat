@echo off
if exist Button.tsx (
    echo Button.tsx found.
    ren Button.tsx button.tmp
    if errorlevel 1 (
        echo Failed to rename Button.tsx to button.tmp
        exit /b 1
    )
    echo Renamed to button.tmp
) else (
    echo Button.tsx not found. Checking if button.tsx exists...
    if exist button.tsx echo button.tsx already exists.
)

if exist button.tmp (
    ren button.tmp button.tsx
    if errorlevel 1 (
        echo Failed to rename button.tmp to button.tsx
        exit /b 1
    )
    echo Renamed button.tmp to button.tsx
)
dir /B | findstr /i "button.tsx"
