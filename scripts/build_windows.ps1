# Builds dist/MX-Bike-Windows-x64.zip containing "MX Bike.exe".
# Run from the repo root in PowerShell:  ./scripts/build_windows.ps1
$ErrorActionPreference = "Stop"
$target = "x86_64-pc-windows-msvc"

cargo build --release --target $target
if ($LASTEXITCODE -ne 0) { throw "cargo build failed" }

$out = "dist/MX Bike"
Remove-Item -Recurse -Force dist -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $out | Out-Null
Copy-Item "target/$target/release/mx-bike.exe" "$out/MX Bike.exe"
@"
MX Bike for Windows (64-bit)

Double-click "MX Bike.exe" to play. Nothing needs installing.

Windows SmartScreen may say it protected your PC because the game isn't
signed. Click "More info", then "Run anyway". You only need to do this once.

Your tracks, bikes, riders and top tens are kept in
%APPDATA%\MX Bike
To share them with the Mac version, open Options, click "Choose folder..."
and pick a folder both computers sync, for example one inside OneDrive.
"@ | Set-Content -Encoding UTF8 "$out/README.txt"

Compress-Archive -Path $out -DestinationPath "dist/MX-Bike-Windows-x64.zip" -Force
Get-Item "dist/MX-Bike-Windows-x64.zip" | Format-List Name, Length
