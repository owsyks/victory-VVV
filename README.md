# victory VVV

Verified working build of VIctory-NVIDIA (clean upstream `923e38c`) for RTX 3060 Ti 8 GB / 16 GB RAM.

## What is here

- **Source tree**: official upstream commit `923e38c` ("Tests: a pending compute pipeline is made at once under #243's compute wait"), unmodified.
- **`victory.exe`**: the verified standard-release binary, SHA256 prefix `C5FF280B` (`C5FF280B193DE5A97A7271B70DD6FFF1506A62F8A035D2CD574367DC79D125D3`).
- **`Play-RTX3060Ti.bat`**: the locked, working launcher.

## Quick start

1. Put `victory.exe` in `target\release\` (create the folder) and keep `Play-RTX3060Ti.bat` beside the repo root.
2. Set `VICTORY_GAME_DIR` to the folder containing `game_scarlett_master.exe` if it is not at the default path.
3. Run `Play-RTX3060Ti.bat`. It warms shaders (`warm --used --jobs 6`) then launches the game at 1280x720 Series S / DLSS Quality / Frame Gen OFF.

## Verified settings

DLSS Quality, 1280x720, `VICTORY_TEXTURE_BACK=1` (ocean/boat read-back), `VICTORY_WATER_LIGHT=0`, `VICTORY_SLOT_EVICT=0`, `VICTORY_TEXTURE_ROOM_PERCENT=65`, `VICTORY_WINDOWS_BAR_MB=256`, `VICTORY_BVH_BUILDER=0`, `VICTORY_HOST_WAVE=32`, `VICTORY_THIN=0`, `VICTORY_TEXTURE_NO_WAIT=0`, default 500 ms pipeline wait, all Frame Gen flags 0. No `VICTORY_VRAM_BUDGET_MB`.

This is a new personal repository, not a fork of upstream.
