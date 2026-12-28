:: MADE BY VYN
:: автоматический поиск лаунчера раста
::================================
@echo off
setlocal enabledelayedexpansion

for /f "skip=2 tokens=2,*" %%a in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do set "STEAM=%%b"
set "STEAM=%STEAM:/=\%"

set "RUST="

for /f "tokens=1,*" %%a in ('type "%STEAM%\steamapps\libraryfolders.vdf" ^| findstr /i "path"') do (
  if /i "%%~a"=="path" (
    set "libpath=%%~b"
    set "libpath=!libpath:/=\!"
    if exist "!libpath!\steamapps\common\Rust\Rust.exe" set "RUST=!libpath!\steamapps\common\Rust\Rust.exe"
  )
)

::================================
if defined RUST (
  start "" "%RUST%" ^
  -steam ^
  -client.headlerp 1000 ^
  -graphics.branding 0 ^
  -console.erroroverlay 0 ^
  -grass.quality 0 ^
  -grass.shadow_distance_ratio 0 ^
  -effects.maxgibs 0 ^
  -effects.maxgibdist 0 ^
  -effects.creationeffects 0 ^
  -player.footik 0 ^
  -player.cold_breath 0 ^
  -player.eye_blinking 0 ^
  -player.eye_movement 0 ^
  -legs.enablelegs 0 ^
  -ai.maxgroundaligndist 1 ^
  -npcwalkanimation.framebudgetms 0.05 ^
  -birdflockswarm.framebudgetms 0.05 ^
  -crabswarm.framebudgetms 0.05 ^
  -jellyfishswarm.framebudgetms 0.05 ^
  -seagullgroupbirds.framebudgetms 0.05 ^
  -render.building_blocked_preview_distance 50 ^
  -signage.texturerequestdistance 20 ^
  -carvablepumpkin.texturerequestdistance 20 ^
  -tattoo.maxloaded 4 ^
  -tattoo.fullresdistance 0 ^
  -rottingflies.hide 1 ^
  -store.preloadweeklyskins 0 ^
  -rgbeffects.enabled 0
) else (
  echo Rust.exe not found
  pause
)
