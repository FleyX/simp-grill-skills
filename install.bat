@echo off
setlocal EnableExtensions

if "%~1"=="/?" goto usage
if "%~1"=="-h" goto usage
if "%~1"=="--help" goto usage
if not "%~2"=="" goto usage_error

set "TARGET=%USERPROFILE%\.agents\skills"
if not "%~1"=="" set "TARGET=%~1"

if not exist "%TARGET%\." mkdir "%TARGET%"
if errorlevel 1 exit /b 1

for /d %%D in ("%~dp0*") do (
    if exist "%%~fD\SKILL.md" (
        if not exist "%TARGET%\%%~nxD\." mkdir "%TARGET%\%%~nxD"
        if errorlevel 1 exit /b 1
        xcopy /E /I /Y /Q "%%~fD\*" "%TARGET%\%%~nxD\" >nul
        if errorlevel 1 exit /b 1
        echo Installed %%~nxD to "%TARGET%\%%~nxD"
    )
)

if not exist "%TARGET%\grill\SKILL.md" exit /b 0
if exist "%TARGET%\grill\SKILL.md.disabled" goto legacy_warning
rem Leave links and junctions untouched (attribute l).
for %%F in ("%TARGET%\grill" "%TARGET%\grill\SKILL.md") do (
    for /f "tokens=1 delims=l" %%A in ("%%~aF") do if not "%%A"=="%%~aF" goto legacy_warning
)

rem Match the last shipped grill/SKILL.md with LF or CRLF line endings.
set "BLOB="
for /f %%H in ('git hash-object --no-filters -- "%TARGET%\grill\SKILL.md" 2^>nul') do set "BLOB=%%H"
if "%BLOB%"=="41edb8568a946d7fafa35f3bcd0e10e4d80e3384" goto disable_legacy
if "%BLOB%"=="cc14bbfe1abe9052cd15b912a5a54ed48e458eb2" goto disable_legacy

:legacy_warning
echo Review possible legacy skill at "%TARGET%\grill\SKILL.md". Left unchanged. 1>&2
exit /b 0

:disable_legacy
ren "%TARGET%\grill\SKILL.md" SKILL.md.disabled || exit /b 1
echo Disabled obsolete grill entry at "%TARGET%\grill\SKILL.md.disabled". Use grilling.
exit /b 0

:usage
echo Usage: %~nx0 [target-directory]
exit /b 0

:usage_error
echo Usage: %~nx0 [target-directory] 1>&2
exit /b 1
