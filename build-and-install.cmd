@echo off
setlocal EnableExtensions
cd /d "%~dp0"
set "APPID=com.custom.ccloud.tv"
set "VERSION=1.0.54"
set "PACKAGE=%~dp0com.custom.ccloud.tv_1.0.54_all.ipk"
set "LOG=%TEMP%\ccloud_install_1025.log"
where ares-package.cmd >nul 2>&1
if errorlevel 1 goto missing_cli
where ares-install.cmd >nul 2>&1
if errorlevel 1 goto missing_cli
where ares-launch.cmd >nul 2>&1
if errorlevel 1 goto missing_cli

echo [1/3] Packaging CCloud %VERSION% ...
call ares-package.cmd . -o .
if errorlevel 1 goto package_error
if not exist "%PACKAGE%" goto package_error

echo [2/3] Installing CCloud %VERSION% on Lg ...
set "ATTEMPT=0"
:retry_install
set /a ATTEMPT+=1
echo Install attempt %ATTEMPT% of 4 ...
call ares-install.cmd -d Lg "%PACKAGE%" > "%LOG%" 2>&1
set "INSTALL_ERROR=%ERRORLEVEL%"
type "%LOG%"
rem webOS CLI can print ERR on stderr but still return exit code 0.
findstr /i /c:"ares-install ERR" /c:"duplicate command" /c:"failure" "%LOG%" >nul
if not errorlevel 1 goto install_retry_or_fail
if not "%INSTALL_ERROR%"=="0" goto install_retry_or_fail
rem Require explicit success feedback from the installer, not only a zero exit code.
findstr /i /c:"success" "%LOG%" >nul
if errorlevel 1 goto install_no_confirmation
echo Installation confirmed by ares-install.
goto launch

:install_retry_or_fail
if %ATTEMPT% GEQ 4 goto install_error
echo Install service is busy or failed. Waiting 8 seconds before retry...
timeout /t 8 /nobreak >nul
goto retry_install

:install_no_confirmation
echo ERROR: Installer returned no explicit success indication.
echo Please check current installation with:
echo   ares-install.cmd -d Lg --listfull
pause
exit /b 1

:launch
echo [3/3] Launching CCloud ...
call ares-launch.cmd -d Lg "%APPID%"
if errorlevel 1 goto launch_error
echo SUCCESS: Installation reported success and app launched.
pause
exit /b 0

:missing_cli
echo ERROR: webOS CLI not found. Install with npm.cmd install -g @webos-tools/cli@3.2.6
pause
exit /b 1
:package_error
echo ERROR: Packaging failed or expected IPK missing.
pause
exit /b 1
:install_error
echo ERROR: Installation did not succeed after 4 attempts.
echo Do not assume v%VERSION% was installed. Wait and retry later.
pause
exit /b 1
:launch_error
echo ERROR: Installer succeeded but launch failed.
pause
exit /b 1
