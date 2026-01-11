@echo off
:: ===== SELF-ELEVATE TO ADMIN =====
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

setlocal EnableDelayedExpansion

:: ===== MENU =====
cls
echo ===============================
echo   quick script launcher
echo ===============================
echo.
echo 1. Exit
echo 2. Chris Titus Win Utility
echo 3. MAS Activation Bypass 
echo 4. Win11 Debloat
echo 5. Goto Uefi / bios
echo 6. Create Restore Point 
echo 7. Clear temp 

echo.

set /p choice=Select option: 

:: ===== EXECUTION POLICY (SESSION ONLY) =====
powershell -NoProfile -Command "Set-ExecutionPolicy Unrestricted -Scope Process -Force"

if "%choice%"=="1" exit
if "%choice%"=="2" goto TITUS
if "%choice%"=="3" goto MAS
if "%choice%"=="4" goto DEBLOAT
if "%choice%"=="5" (
    echo Restarting to UEFI / BIOS...
    powershell -NoProfile -Command "shutdown /r /fw /t 0"
    exit /b
)
if "%choice%"=="6" (
    powershell -NoProfile -ExecutionPolicy Unrestricted -Command ^
      "Checkpoint-Computer -Description 'Manual Restore Point' -RestorePointType 'MODIFY_SETTINGS'"
    echo Restore Point Created.
    goto END
)
if "%choice%"=="7" (
    echo Clearing Temp Files...
    rd /s /q "%temp%"
    md "%temp%"
    echo Temp Files Cleared.
    goto END
)

goto END

:: ===== OPTION 1 =====
:TITUS
powershell -NoProfile -ExecutionPolicy Unrestricted -Command ^
  "irm 'https://christitus.com/win' | iex"
goto END


:: ===== OPTION 2 =====


:MAS
powershell -NoProfile -ExecutionPolicy Unrestricted -Command ^
  "irm https://get.activated.win | iex"
goto END

:: ===== OPTION 3 =====
:DEBLOAT
powershell -NoProfile -ExecutionPolicy Unrestricted -Command ^
  "irm 'https://github.com/Raphire/Win11Debloat/releases/download/2025.12.29/Get.ps1' | iex"
goto END




:END
echo.
pause
endlocal
