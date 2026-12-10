@echo off
setlocal enabledelayedexpansion

REM === Default downloads folder ===
set "DEFAULT=%USERPROFILE%\Downloads"

echo ============================================
echo   Auto-Sort Files by Extension
echo ============================================
echo.
echo Default folder detected:
echo   %DEFAULT%
echo.
echo Press ENTER to use this folder
echo OR paste another folder path and press ENTER.
echo.

set "TARGET="
set /p TARGET="Folder to sort: "

REM === If user pressed Enter, use default ===
if "%TARGET%"=="" (
    set "TARGET=%DEFAULT%"
)

REM === Validate folder exists ===
if not exist "%TARGET%" (
    echo.
    echo ERROR: Folder does not exist.
    echo Please check the path and try again.
    pause
    exit /b
)

echo.
echo Sorting files in: %TARGET%
echo.

REM === Loop through all files in target folder ===
for %%F in ("%TARGET%\*.*") do (

    REM Skip directories
    if "%%~aF"=="d" (
        REM directory, skip
    ) else (

        REM Get extension without dot
        set "EXT=%%~xF"
        set "EXT=!EXT:~1!"

        REM Skip .bat files
        if /I "!EXT!"=="bat" (
            echo Skipping batch file: %%~nxF
        ) else (

            REM Create folder if needed
            if not exist "%TARGET%\!EXT!" (
                mkdir "%TARGET%\!EXT!"
            )

            REM Move file
            echo Moving "%%~nxF" to "%TARGET%\!EXT!\"
            move "%%F" "%TARGET%\!EXT!\" >nul
        )
    )
)

echo.
echo Sorting complete.
pause
