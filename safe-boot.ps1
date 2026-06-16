$source = Split-Path $PSScriptRoot -Parent
$target = Join-Path $PSScriptRoot ".boot"

# .boot anlegen, falls nicht vorhanden
New-Item -ItemType Directory -Path $target -Force | Out-Null

$extensions = @(
    "*.bootinfo",
    "*.bootinfo_guids",
    "*.compileinfo"
)

foreach ($pattern in $extensions) {
    Get-ChildItem -Path $source -Filter $pattern -File |
        Copy-Item -Destination $target -Force
}