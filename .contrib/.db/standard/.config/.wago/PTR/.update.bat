@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "DOWNLOAD_FAILED="
pushd "%~dp0"
if errorlevel 1 goto :cannot_enter
set "SHARED=%~dp0..\..\..\..\..\.tools\.wago.update.bat"
set "LOCALES=deDE esES esMX frFR itIT koKR ptBR ruRU zhCN zhTW"
@REM Refresh current PTR CSVs and remove stale matches only after every download succeeds.
call "%SHARED%" downloadptr Achievement
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr AreaTable
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr ArtifactAppearance
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr BattlePetSpecies
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr ContentTuning
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr Criteria
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr CriteriaTree
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr GlyphProperties
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptrrenamed Holiday Holidays
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr HouseDecor
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr Item
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptrcleaned ItemBonus
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr ItemEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr ItemModifiedAppearance
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr ItemXItemEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr ItemSearchName
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr ModifierTree
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call :downloadlocalized QuestLine
call "%SHARED%" downloadptr QuestLineXQuest
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr SkillLineAbility
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptrcleaned SpellEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr TaxiNodes
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr TransmogSet
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr TransmogSetItem
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr UiMap
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr UiMapAssignment
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadptr WorldMapOverlay
if errorlevel 1 set "DOWNLOAD_FAILED=1"
if defined DOWNLOAD_FAILED goto :download_failed
set "CLEANUP_FAILED="
call :remove_obsolete "%~1"
if defined CLEANUP_FAILED goto :download_failed
popd
endlocal & exit /b 0
:download_failed
popd
endlocal & exit /b 1
:cannot_enter
endlocal & exit /b 1
:downloadlocalized
call "%SHARED%" downloadptr %~1
if errorlevel 1 set "DOWNLOAD_FAILED=1"
for %%L in (%LOCALES%) do (
	call "%SHARED%" downloadptrlocale %~1 %%L
	if errorlevel 1 set "DOWNLOAD_FAILED=1"
)
exit /b 0
:remove_obsolete
REM Let DIR expand the quoted prefix. FOR alone can skip quoted wildcards
REM under Wine, leaving obsolete CSVs in the Parser input directory.
for /F "delims=" %%F in ('dir /B /A:-D "%~1*.csv" 2^>nul') do if exist "%%~fF" call :delete_if_stale "%%~fF"
exit /b 0
:delete_if_stale
for %%K in (Achievement.csv AreaTable.csv ArtifactAppearance.csv BattlePetSpecies.csv ContentTuning.csv Criteria.csv CriteriaTree.csv GlyphProperties.csv Holiday.csv HouseDecor.csv Item.csv ItemBonus.csv ItemEffect.csv ItemModifiedAppearance.csv ItemXItemEffect.csv ItemSearchName.csv ModifierTree.csv QuestLine.csv QuestLineXQuest.csv SkillLineAbility.csv SpellEffect.csv TaxiNodes.csv TransmogSet.csv TransmogSetItem.csv UiMap.csv UiMapAssignment.csv WorldMapOverlay.csv) do if /I "%~nx1"=="%%K" exit /b 0
for %%L in (%LOCALES%) do if /I "%~nx1"=="QuestLine.%%L.csv" exit /b 0
del /Q "%~1" >nul 2>nul
if exist "%~1" (
	echo ERROR: Could not remove obsolete PTR CSV "%~1". Rerun the update to retry.
	set "CLEANUP_FAILED=1"
)
exit /b 0
