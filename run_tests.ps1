# Запуск тестов GUT в headless режиме
param(
    [string]$TestFile = ""
)

$godotCmd = ""
if (Test-Path "E:\Godot\godot_console.exe") {
    $godotCmd = "E:\Godot\godot_console.exe"
} elseif (Test-Path "E:\Godot\godot.exe") {
    $godotCmd = "E:\Godot\godot.exe"
} else {
    $found = Get-Command godot* -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty Source
    if ($found) {
        $godotCmd = $found
    }
}

if (-not $godotCmd) {
    Write-Warning "Godot binary not found. Please ensure Godot 4 is installed in E:\Godot or in PATH."
    exit 1
}

if ($TestFile) {
    & $godotCmd --headless -s addons/gut/gut_cmdln.gd -gtest="res://$TestFile"
} else {
    & $godotCmd --headless -s addons/gut/gut_cmdln.gd
}
