@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "DOWNLOAD_FAILED="
pushd "%~dp0"
if errorlevel 1 goto :cannot_enter
set "BUILD=%~1"
set "SHARED=%~dp0..\..\..\..\..\..\.tools\.wago.update.bat"
set "FORCE_OVERWRITE="
if /i "%~2"=="force_overwrite" set "FORCE_OVERWRITE=1"
call :downloadlocalized HolidayNames
@REM call :downloadlocalized QuestLine

if defined DOWNLOAD_FAILED goto :download_failed
popd
endlocal & exit /b 0
:download_failed
popd
endlocal & exit /b 1
:cannot_enter
endlocal & exit /b 1

:downloadlocalized
call "%SHARED%" download %~1
if errorlevel 1 set "DOWNLOAD_FAILED=1"
for %%L in (deDE esES esMX frFR itIT koKR ptBR ruRU zhCN zhTW) do (
	call "%SHARED%" downloadlocale %~1 %%L
	if errorlevel 1 set "DOWNLOAD_FAILED=1"
)
exit /b 0
