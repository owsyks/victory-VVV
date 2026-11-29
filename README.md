# victory VVV

Verified working build of VIctory-NVIDIA (clean upstream `923e38c`) for **RTX 3060 Ti 8 GB / 16 GB RAM**. This is a new personal repository, not a fork.

## What is here

- **Source tree**: official upstream commit `923e38c` ("Tests: a pending compute pipeline is made at once under #243's compute wait"), unmodified.
- **`victory.exe`**: verified standard-release binary, SHA256 `C5FF280B193DE5A97A7271B70DD6FFF1506A62F8A035D2CD574367DC79D125D3`.
- **`Play-VVV.bat`** — quick setup / selector (recommended entry point).
- **`Play-RTX3060Ti.bat`** — the verified launcher with the tuned environment.

## Quick start

1. **Run `Play-VVV.bat`** and pick:
   - `[1] Auto setup + play` — finds `game_scarlett_master.exe`, saves its folder to `game-path.txt`, warms shaders, and launches. Fastest path.
   - `[2] Play` — uses the saved game folder, no menu next time you run `Play-RTX3060Ti.bat`.
   - `[3] Choose game folder manually` — paste/drag the path to `game_scarlett_master.exe` if auto-detect fails.
   - `[4] Clear saved game path`, `[5] Exit`.
2. You can also run `Play-RTX3060Ti.bat` directly once `game-path.txt` exists (or set `VICTORY_GAME_DIR`).

`Play-VVV.bat` looks for the game in: the repo folder, its parent, the current folder, `%USERPROFILE%\Downloads\GTA6.Xbox.v1.0.2.1-CYBERLEEK`, `%USERPROFILE%\Downloads`, `C:\Games`, `D:\`, `E:\`. If none match, use option 3.

The launcher warms shaders (`warm --used --jobs 6`) before every run, then starts the game at 1280x720 Series S / DLSS Quality / Frame Gen OFF.

## Verified environment (built into Play-RTX3060Ti.bat)

DLSS Quality, 1280x720, `VICTORY_TEXTURE_BACK=1` (ocean/boat read-back), `VICTORY_WATER_LIGHT=0`, `VICTORY_SLOT_EVICT=0`, `VICTORY_TEXTURE_ROOM_PERCENT=65`, `VICTORY_WINDOWS_BAR_MB=256`, `VICTORY_BVH_BUILDER=0`, `VICTORY_HOST_WAVE=32`, `VICTORY_THIN=0`, `VICTORY_TEXTURE_NO_WAIT=0`, default 500 ms pipeline wait, all Frame Gen flags 0. No `VICTORY_VRAM_BUDGET_MB`, no `VICTORY_WAVE_WIDE`, no `VICTORY_SLOT_EVICT=1`.

## Notes

- Keep `victory.exe` beside the `.bat` files (or in `target\release\`).
- Real saves live in `%LOCALAPPDATA%\victory` / `%LOCALAPPDATA%\VIctory` and are never touched by the launcher.
- In-game: F1 = settings menu, F3 = stats overlay.
- On 16 GB RAM, close Chrome/VS Code/Discord before playing.
