@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "DOWNLOAD_FAILED="
@REM Pass "force_overwrite" to replace a damaged cache after validation.
set "FORCE_OVERWRITE="
if /i "%~1"=="force_overwrite" set "FORCE_OVERWRITE=1"
pushd "%~dp0"
if errorlevel 1 goto :cannot_enter
set "BUILD=11.2.7.65299"
set "SHARED=%~dp0..\..\..\..\..\.tools\.wago.update.bat"
@REM Download new file versions
call "%SHARED%" downloadraw Achievement
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadrawrenamed AreaTable areatable
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw ArtifactAppearance
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadrawrenamed BattlePetSpecies battlepetspecies
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw ContentTuning
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw Criteria
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw CriteriaTree
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw GlyphProperties
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadrawrenamed Holiday Holidays
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw HouseDecor
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw Item
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadcleaned ItemBonus
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw ItemEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw ItemModifiedAppearance
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw ItemXItemEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw ItemSearchName
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw ModifierTree
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw SkillLineAbility
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadcleaned SpellEffect
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw TaxiNodes
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw TransmogSet
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw TransmogSetItem
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw UiMap
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadraw UiMapAssignment
if errorlevel 1 set "DOWNLOAD_FAILED=1"
call "%SHARED%" downloadrawrenamed WorldMapOverlay worldmapoverlay
if errorlevel 1 set "DOWNLOAD_FAILED=1"
if defined DOWNLOAD_FAILED goto :download_failed
popd
endlocal & exit /b 0
:download_failed
popd
endlocal & exit /b 1
:cannot_enter
endlocal & exit /b 1
