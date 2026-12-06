# Injector (Work in Progress)

A planned retro memory-hacking sandbox game in **Godot 4 (GDScript)** where the player would scan virtual memory for live game values, write scripts in a custom mini-Python language, and face a heuristic anti-cheat engine.

> [!NOTE]
> Early design stage. Gameplay systems (memory scanner, scripting VM, anti-cheat) are not implemented yet; development is paused for now.

## What's in the Repo Now

- **Godot 4 project skeleton:** `project.godot` and directory layout (`game/actors/`, `game/core/`, `game/maps/`, `game/ui/`).
- **Centralized balance constants:** `game/core/balance.gd` containing initial tuning numbers and thresholds.
- **GUT test framework setup:** `addons/gut/`, `.gutconfig.json`, `run_tests.ps1`, and a placeholder test (`tests/test_dummy.gd`) wired for headless execution.
- **Design documentation:** [`DESIGN.md`](DESIGN.md) (detailed architecture spec in Russian), [`DEVLOG.md`](DEVLOG.md), and [`IDEAS.md`](IDEAS.md).

## Planned Architecture

- Pure `RefCounted` simulation core in `game/core/` decoupled from Godot scene nodes.
- TDD workflow for core modules using headless GUT tests.
- All tuning numbers, memory limits, and tick budgets centralized in `game/core/balance.gd`.

## Running Tests (Headless)

Requires Godot 4.x:

```bash
godot --headless -s addons/gut/gut_cmdln.gd
```

Or on Windows PowerShell:

```powershell
.\run_tests.ps1
```

## License

[MIT](LICENSE)
