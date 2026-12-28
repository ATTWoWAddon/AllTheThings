@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "DOWNLOAD_FAILED="
@REM Pass "force_overwrite" to replace a damaged cache after validation.
set "FORCE_OVERWRITE="
if /i "%~1"=="force_overwrite" set "FORCE_OVERWRITE=1"
pushd "%~dp0"
if errorlevel 1 goto :cannot_enter
set "BUILD=5.5.0.61051"
set "SHARED=%~dp0..\..\..\..\..\..\.tools\.wago.update.bat"
@REM Download Warlords of Draenor Classic database
call "%SHARED%" downloadrawkeep HolidayNames
if errorlevel 1 set "DOWNLOAD_FAILED=1"
for %%L in (deDE esES esMX frFR itIT koKR ptBR ruRU zhCN zhTW) do (
	call "%SHARED%" downloadrawlocale HolidayNames %%L
	if errorlevel 1 set "DOWNLOAD_FAILED=1"
)
if defined DOWNLOAD_FAILED goto :download_failed
popd
endlocal & exit /b 0
:download_failed
popd
endlocal & exit /b 1
:cannot_enter
endlocal & exit /b 1
