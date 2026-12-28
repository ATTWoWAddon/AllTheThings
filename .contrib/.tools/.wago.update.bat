REM Shared helper for Wago CSV downloads and normalization.
REM Caller sets BUILD and the working directory to the intended destination.
REM download* preserves legacy cleaner/filter behavior; raw verbs preserve row order.
@echo off
setlocal EnableExtensions DisableDelayedExpansion
REM An inherited ERRORLEVEL variable would mask the status reported by cmd.
set "ERRORLEVEL="
call :%*
set "RESULT=%ERRORLEVEL%"
endlocal & exit /b %RESULT%

:download
echo Downloading %~1...
call :fetch "%~1" "%~1" "" clean 1 respect 1
exit /b %ERRORLEVEL%

:downloadrenamed
echo Downloading %~2 as %~1...
call :fetch "%~1" "%~2" "" clean 1 respect 1
exit /b %ERRORLEVEL%

:downloadlocale
echo Downloading %~1 for locale %~2...
call :fetch "%~1" "%~1" "%~2" clean 1 respect 1
exit /b %ERRORLEVEL%

:downloadraw
echo Downloading %~1...
call :fetch "%~1" "%~1" "" format 1 respect 0
exit /b %ERRORLEVEL%

:downloadrawrenamed
echo Downloading %~2 as %~1...
call :fetch "%~1" "%~2" "" format 1 respect 0
exit /b %ERRORLEVEL%

:downloadrawkeep
echo Downloading %~1...
call :fetch "%~1" "%~1" "" format 0 respect 0
exit /b %ERRORLEVEL%

:downloadrawlocale
echo Downloading %~1 for locale %~2...
call :fetch "%~1" "%~1" "%~2" format 0 respect 0
exit /b %ERRORLEVEL%

:downloadcleaned
echo Downloading %~1...
call :fetch "%~1" "%~1" "" clean 1 process 0
exit /b %ERRORLEVEL%

:downloadptr
echo Downloading PTR %~1...
call :fetchptr "%~1" "%~1" format
exit /b %ERRORLEVEL%

:downloadptrlocale
echo Downloading PTR %~1 for locale %~2...
call :fetchptr "%~1" "%~1" format "%~2"
exit /b %ERRORLEVEL%

:downloadptrrenamed
echo Downloading PTR %~2 as %~1...
call :fetchptr "%~1" "%~2" format
exit /b %ERRORLEVEL%

:downloadptrcleaned
echo Downloading PTR %~1...
call :fetchptr "%~1" "%~1" clean
exit /b %ERRORLEVEL%

:fetch
if not defined BUILD (
	echo ERROR: BUILD is not set for Wago download "%~1".
	exit /b 1
)

set "FILENAME=%~1"
set "REMOTE=%~2"
set "LOCALE=%~3"
set "MODE=%~4"
set "PRUNE_OLD=%~5"
set "REFRESH_MODE=%~6"
set "USE_HOTFIXES=%~7"

if /I "%FILENAME%"=="AchievementCategory" set "REMOTE=Achievement_Category"
set "STEM=%FILENAME%"
set "LOCALEARG="
if not "%LOCALE%"=="" (
	set "STEM=%FILENAME%.%LOCALE%"
	set "LOCALEARG=&locale=%LOCALE%"
)

set "TARGET=%STEM%.%BUILD%.csv"
set "TARGETFULL=%CD%\%TARGET%"
set "STAGE_FROM_EXISTING=0"

REM force_overwrite must download a fresh copy even for raw or locally
REM cleaned tables. Validate it in staging before touching the cached file.
if not defined FORCE_OVERWRITE if exist "%TARGETFULL%" (
	if /I not "%REFRESH_MODE%"=="process" goto :checkPublished
	set "STAGE_FROM_EXISTING=1"
)

set "URL=https://wago.tools/db2/%REMOTE%/csv?build=%BUILD%%LOCALEARG%"
if "%USE_HOTFIXES%"=="1" set "URL=%URL%&useHotfixes"

call :stageAndPublish
if not "%ERRORLEVEL%"=="0" exit /b 1
if not "%PRUNE_OLD%"=="1" exit /b 0

:checkPublished
REM Check cached files even if no older build exists. The cleaner validates
REM the published file before removing matching, strictly older versions.
if "%PRUNE_OLD%"=="1" (
	"%~dp0CSVCleaner.exe" --wago --prune-older "%TARGETFULL%"
) else (
	"%~dp0CSVCleaner.exe" --wago --check-only "%TARGETFULL%"
)
if not "%ERRORLEVEL%"=="0" exit /b 1
exit /b 0

:fetchptr
set "FILENAME=%~1"
set "REMOTE=%~2"
set "MODE=%~3"
set "LOCALE=%~4"
if /I "%FILENAME%"=="AchievementCategory" set "REMOTE=Achievement_Category"

set "TARGET=%FILENAME%.csv"
set "URL=https://wago.tools/db2/%REMOTE%/csv?useHotfixes"
if not "%LOCALE%"=="" (
	set "TARGET=%FILENAME%.%LOCALE%.csv"
	set "URL=https://wago.tools/db2/%REMOTE%/csv?locale=%LOCALE%&useHotfixes"
)
set "TARGETFULL=%CD%\%TARGET%"

set "STAGE_FROM_EXISTING=0"
goto :stageAndPublish

:stageAndPublish
set "STAGE=%TARGETFULL%.%RANDOM%.%RANDOM%.tmp"
if exist "%STAGE%" goto :stageAndPublish

REM Check the exact exit code outside each block. A .NET host failure can
REM return a negative status, which "if errorlevel 1" would miss.
if "%STAGE_FROM_EXISTING%"=="1" (
	copy /B "%TARGETFULL%" "%STAGE%" >nul
) else (
	curl --fail --location --silent --show-error --output "%STAGE%" "%URL%"
)
if not "%ERRORLEVEL%"=="0" goto :stageFailed

if /I "%MODE%"=="clean" (
	"%~dp0CSVCleaner.exe" --wago "%STAGE%" "%~dp0%FILENAME%.regex"
) else (
	"%~dp0CSVCleaner.exe" --wago --format-only "%STAGE%"
)
if not "%ERRORLEVEL%"=="0" goto :stageFailed

move /Y "%STAGE%" "%TARGETFULL%" >nul
if not "%ERRORLEVEL%"=="0" goto :stageFailed
exit /b 0

:stageFailed
if exist "%STAGE%" del /Q "%STAGE%" >nul 2>nul
echo ERROR: Wago processing failed for "%TARGETFULL%"; the existing destination was not replaced.
exit /b 1
