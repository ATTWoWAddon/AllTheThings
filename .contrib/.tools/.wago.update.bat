REM Shared helper for Wago CSV downloads and normalization.
REM Caller sets BUILD and the working directory to the intended destination.
REM download* preserves legacy cleaner/filter behavior; raw verbs preserve row order.
@echo off
setlocal EnableExtensions DisableDelayedExpansion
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
call :fetch "%~1" "%~1" "" format 1 skip 0
exit /b %ERRORLEVEL%

:downloadrawrenamed
echo Downloading %~2 as %~1...
call :fetch "%~1" "%~2" "" format 1 skip 0
exit /b %ERRORLEVEL%

:downloadrawkeep
echo Downloading %~1...
call :fetch "%~1" "%~1" "" format 0 skip 0
exit /b %ERRORLEVEL%

:downloadrawlocale
echo Downloading %~1 for locale %~2...
call :fetch "%~1" "%~1" "%~2" format 0 skip 0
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
set "REMOVE_OLD_AFTER=0"

if /I "%REFRESH_MODE%"=="skip" if exist "%TARGETFULL%" exit /b 0
if /I "%REFRESH_MODE%"=="respect" if exist "%TARGETFULL%" if not defined FORCE_OVERWRITE exit /b 0
if /I "%REFRESH_MODE%"=="process" if exist "%TARGETFULL%" set "STAGE_FROM_EXISTING=1"
if not exist "%TARGETFULL%" if "%PRUNE_OLD%"=="1" set "REMOVE_OLD_AFTER=1"

set "URL=https://wago.tools/db2/%REMOTE%/csv?build=%BUILD%%LOCALEARG%"
if "%USE_HOTFIXES%"=="1" set "URL=%URL%&useHotfixes"

call :stageAndPublish "%TARGETFULL%" "%URL%" "%MODE%" "%FILENAME%.regex" "%REMOVE_OLD_AFTER%" "%STEM%" "%STAGE_FROM_EXISTING%"
exit /b %ERRORLEVEL%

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

call :stageAndPublish "%TARGETFULL%" "%URL%" "%MODE%" "%FILENAME%.regex" 0 "%FILENAME%" 0
exit /b %ERRORLEVEL%

:stageAndPublish
set "FINAL=%~1"
set "URL=%~2"
set "MODE=%~3"
set "REGEX=%~4"
set "REMOVE_OLD_AFTER=%~5"
set "STEM=%~6"
set "STAGE_FROM_EXISTING=%~7"

:stageNewTemp
set "STAGE=%FINAL%.%RANDOM%.%RANDOM%.tmp"
if exist "%STAGE%" goto :stageNewTemp

if "%STAGE_FROM_EXISTING%"=="1" (
	copy /B "%FINAL%" "%STAGE%" >nul
	if errorlevel 1 goto :stageFailed
) else (
	curl --fail --location --silent --show-error --output "%STAGE%" "%URL%"
	if errorlevel 1 goto :stageFailed
)

if /I "%MODE%"=="clean" (
	"%~dp0CSVCleaner.exe" "%STAGE%" "%~dp0%REGEX%"
	if errorlevel 1 goto :stageFailed
) else (
	"%~dp0CSVCleaner.exe" --format-only "%STAGE%"
	if errorlevel 1 goto :stageFailed
)

move /Y "%STAGE%" "%FINAL%" >nul
if errorlevel 1 goto :stageFailed

if "%REMOVE_OLD_AFTER%"=="1" (
	for %%D in (0 1 2 3 4 5 6 7 8 9) do for %%F in ("%STEM%.%%D*.csv") do if exist "%%~fF" if /I not "%%~fF"=="%FINAL%" del /Q "%%~fF"
)
exit /b 0

:stageFailed
if exist "%STAGE%" del /Q "%STAGE%" >nul 2>nul
echo ERROR: Wago processing failed for "%FINAL%"; the existing destination was not replaced.
exit /b 1
