@echo off
echo ============================================
echo   PowerShell Chinese Encoding Fix
echo   Run as Administrator!
echo ============================================
echo.

echo [1/4] Setting system locale to UTF-8 ...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Nls\CodePage" /v ACP /t REG_SZ /d 65001 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Nls\CodePage" /v OEMCP /t REG_SZ /d 65001 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Nls\CodePage" /v MACCP /t REG_SZ /d 65001 /f >nul 2>&1
echo       ACP/OEMCP set to 65001 (UTF-8)

echo [2/4] Writing PowerShell 5.x Profile ...
set "PSDIR=%USERPROFILE%\Documents\WindowsPowerShell"
if not exist "%PSDIR%" mkdir "%PSDIR%"
(
echo # Fix Chinese character encoding
echo [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
echo [Console]::InputEncoding = [System.Text.Encoding]::UTF8
echo $OutputEncoding = [System.Text.Encoding]::UTF8
echo chcp 65001 ^| Out-Null
) > "%PSDIR%\Microsoft.PowerShell_profile.ps1"
echo       Profile written to %PSDIR%\Microsoft.PowerShell_profile.ps1

echo [3/4] Setting console font ...
reg add "HKCU\Console" /v FaceName /t REG_SZ /d "Consolas" /f >nul 2>&1
reg add "HKCU\Console" /v FontFamily /t REG_DWORD /d 0x36 /f >nul 2>&1
echo       Font set to Consolas

echo [4/4] Checking PowerShell 7 ...
set "PS7DIR=%USERPROFILE%\Documents\PowerShell"
if exist "%PS7DIR%" (
    (
    echo # Fix Chinese character encoding
    echo [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
    echo [Console]::InputEncoding = [System.Text.Encoding]::UTF8
    echo $OutputEncoding = [System.Text.Encoding]::UTF8
    echo chcp 65001 ^| Out-Null
    ) > "%PS7DIR%\Microsoft.PowerShell_profile.ps1"
    echo       PowerShell 7 Profile written
) else (
    echo       PowerShell 7 not installed, skipped
)

echo.
echo ============================================
echo   Done! Please RESTART your computer.
echo ============================================
echo.
pause
