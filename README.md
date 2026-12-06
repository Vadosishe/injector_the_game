# Injector — Retro Memory-Hacking Sandbox (Godot 4)

A systems-driven sandbox game built with **Godot 4 (GDScript)** where you explore how game memory works under the hood: scan virtual RAM for live values, write automation/cheat scripts in a custom **mini-Python VM** with tick budgets, and test your stealth against a heuristic **anti-cheat engine**.

## Highlights

- **Decoupled Simulation Core (`game/core/`):** Pure `RefCounted` GDScript modules (virtual memory, scanner, lexer/parser/interpreter, anti-cheat, centralized `balance.gd`) completely decoupled from Godot scene nodes for deterministic headless execution.
- **Custom Mini-Python VM:** Built-in scripting pipeline with instruction/tick budget constraints so scripts run safely inside the game loop.
- **TDD with GUT (Godot Unit Test):** Automated headless unit tests in `tests/` run via `addons/gut/gut_cmdln.gd`.

## Running Tests (Headless)

Requires Godot 4.x:

```bash
godot --headless -s addons/gut/gut_cmdln.gd
```

Or on Windows PowerShell:

```powershell
.\run_tests.ps1
```

## Project Structure

```text
├── game/          # Core simulation (memory, scanner, VM, anti-cheat) & Godot scenes
├── tests/         # GUT headless unit test suite
├── addons/gut/    # Godot Unit Test framework
├── DESIGN.md      # Detailed game design & architecture specification (RU)
├── DEVLOG.md      # Development log
└── project.godot  # Godot 4 project configuration
```

## License

[MIT](LICENSE)
