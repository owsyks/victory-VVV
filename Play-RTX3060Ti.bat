@echo off
setlocal EnableExtensions DisableDelayedExpansion

echo ============================================================================
echo  victory VVV - VIctory-NVIDIA 923e38c (C5FF280B)
echo  RTX 3060 Ti 8GB / 16GB RAM - 1280x720 Series S - DLSS Quality (FG OFF)
echo ============================================================================
echo  TIP (16 GB RAM): Close Chrome, VS Code, Discord and heavy apps first.
echo  In-game: F1 = Settings menu, F3 = Stats overlay.
echo ============================================================================
echo.

set "REPO=%~dp0"
if "%REPO:~-1%"=="\" set "REPO=%REPO:~0,-1%"

rem --- victory.exe: shipped at repo root, or a built target\release copy ---
set "EXE=%REPO%\victory.exe"
if not exist "%EXE%" set "EXE=%REPO%\target\release\victory.exe"
if not exist "%EXE%" (
  echo ERROR: victory.exe not found (repo root or target\release).
  pause
  exit /b 1
)

rem --- game: saved config, env, then auto-detect ---
set "GAME="
if exist "%REPO%\game-path.txt" set /p "GAME=" < "%REPO%\game-path.txt"
if not defined GAME set "GAME=%VICTORY_GAME_DIR%\game_scarlett_master.exe"
if not exist "%GAME%" (
  for %%D in ("%REPO%" "%REPO%\.." "%CD%" "C:\Users\%USERNAME%\Downloads\GTA6.Xbox.v1.0.2.1-CYBERLEEK") do (
    if exist "%%~D\game_scarlett_master.exe" set "GAME=%%~D\game_scarlett_master.exe"
  )
)
if not exist "%GAME%" (
  echo ERROR: game_scarlett_master.exe not found.
  echo Run Play-VVV.bat first to select the game folder.
  pause
  exit /b 1
)

rem Paths and display
set "VICTORY_CACHE_DIR=%LOCALAPPDATA%\VIctory\cache-nv-clean"
set "VICTORY_DISPLAY_MODE=1280x720"
set "VICTORY_HOST_WAVE=32"

rem Clean submission and rendering (VICTORY_THIN=0, default 500ms pipeline wait)
set "VICTORY_THIN=0"
set "VICTORY_JOIN_PARTS=6"
set "VICTORY_RELAY=1"
set "VICTORY_RELAY_COPY=1"
set "VICTORY_WIDE_BACK=1"
set "VICTORY_CARD_REHASH_RUNS=1"
set "VICTORY_JOIN_COPIES=1"
set "VICTORY_CARD_STEPS=0"
set "VICTORY_CARD_AWAKE=1"
set "VICTORY_CARD_BUFFERS_MIN_KB=64"
set "VICTORY_INDIRECT_WINDOW=1"
set "VICTORY_INDIRECT_BATCH=2"
set "VICTORY_UPLOAD_AHEAD=1"
set "VICTORY_SHOW_AFTER=1"
set "VICTORY_MAP_THREADS=1"
set "VICTORY_WC_NO_BACK=1"
set "VICTORY_WC_NO_BACK_MIN_KB=1024"
set "VICTORY_SOFT_VIEWS=copies"
set "VICTORY_TEXTURE_POOL=1"
set "VICTORY_RIPE_BLOCKS=0"
set "VICTORY_TEXTURE_NO_WAIT=0"
set "VICTORY_TEX_MIP_SKIP=0"
set "VICTORY_TEXTURE_CATCHUP=0"
set "VICTORY_TEXTURE_STAGE_MS=16"
set "VICTORY_LEVELS_ON_DEMAND=0"
set "VICTORY_PRELUDE_UPLOADS=1"
set "VICTORY_SHOW_NEW_LATER=1"
set "VICTORY_POOL_SMALL=0"
set "VICTORY_TABLED_REREAD=1"
set "VICTORY_QUEUE_HOST_TEXTURES=0"
set "VICTORY_HEAP_SYNC_FIRST=1"
set "VICTORY_SYNC_IN_PLACE=1"
set "VICTORY_SPANS_QUICK=1"
set "VICTORY_SYNC_FINE=1"
set "VICTORY_HEAP_SYNC_AT_SUBMIT=1"
set "VICTORY_AMBIENT=0.8"
set "VICTORY_AMBIENT_AIR=1.5"
set "VICTORY_AMBIENT_SPECULAR=1"
set "VICTORY_EARLY_DEPTH=1"
set "VICTORY_LEAVE_OUT=02384a60fda6f2d0,731a39171b568298"
set "VICTORY_PIPELINE_BOOK=1"
set "VICTORY_FRAME_INTERVAL_US=1000"

rem NVIDIA DLSS Super Resolution (Quality), ALL Frame Gen OFF
if exist "%REPO%\nvidia-sdk\Streamline\bin\x64\sl.interposer.dll" (
  set "VICTORY_DLSS=1"
  set "VICTORY_DLSS_MODE=quality"
  set "VICTORY_STREAMLINE_DIR=%REPO%\nvidia-sdk\Streamline\bin\x64"
)
set "VICTORY_FRAMEGEN=0"
set "VICTORY_MFG_UNLOCKER=0"
set "VICTORY_FSR_FRAMEGEN=0"
set "VICTORY_FRAMEGEN_X=0"

rem Safe 8GB VRAM / 16GB RAM budgets (NO hard texture/geometry starvation caps)
set "VICTORY_WINDOWS_BAR_MB=256"
set "VICTORY_TEXTURE_ROOM_PERCENT=65"
rem Slot eviction stays OFF: it released live textures and broke boats/faces.
set "VICTORY_SLOT_EVICT=0"
set "VICTORY_KEEP_FREED=0"
set "VICTORY_LATE_WAIT_LISTS=256"
set "VICTORY_SNAPSHOT_POOL=128"
set "VICTORY_KEEP_SNAPSHOTS_MB=64"
rem Ocean height/displacement: the CPU reads these; boats float on them.
set "VICTORY_TEXTURE_BACK=1"
set "VICTORY_WATER_LIGHT=0"
set "VICTORY_RAW_VIEWS=0"
set "VICTORY_LOG=warn"

pushd "%REPO%"

echo Checking shader pipeline cache (fast --used warm)...
"%EXE%" warm --used --jobs 6
echo.

start "victory VVV" /high /wait "%EXE%" run "%GAME%" --console series-s --execute
set "RC=%errorlevel%"
popd
if not "%RC%"=="0" (
  echo.
  echo victory.exe exited with code %RC%.
  pause
)
exit /b %RC%
