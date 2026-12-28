@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "DOWNLOAD_FAILED="
pushd "%~dp0"
if errorlevel 1 goto :cannot_enter
set "BUILD=1.60.1.71619"
@REM Pass "force_overwrite" to refresh files already downloaded for this build.
set "FORCE_OVERWRITE="
if /i "%~1"=="force_overwrite" set "FORCE_OVERWRITE=1"

set "SHARED=%~dp0..\..\..\..\.tools\.wago.update.bat"

@REM Download new file versions
call "%SHARED%" download Achievement
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download AreaTable
if errorlevel 1 set "DOWNLOAD_FAILED=1"
@REM call "%SHARED%" download ArtifactAppearance
call "%SHARED%" download BattlePetSpecies
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download ContentTuning
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download Criteria
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download CriteriaTree
if errorlevel 1 set "DOWNLOAD_FAILED=1"
@REM call "%SHARED%" download GlyphProperties
call "%SHARED%" downloadrenamed Holiday Holidays
if errorlevel 1 set "DOWNLOAD_FAILED=1"
@REM call "%SHARED%" download HouseDecor
call "%SHARED%" download Item
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download ItemBonus
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download ItemEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download ItemModifiedAppearance
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download ItemXItemEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download ItemSearchName
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download ModifierTree
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download QuestLineXQuest
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download SkillLineAbility
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download SpellEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download TaxiNodes
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download TransmogSet
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download TransmogSetItem
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download UiMap
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download UiMapAssignment
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" download WorldMapOverlay
if errorlevel 1 set "DOWNLOAD_FAILED=1"

call :downloadlocalized HolidayNames
call :downloadlocalized QuestLine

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
