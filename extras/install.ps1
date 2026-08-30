$ErrorActionPreference = "Stop"

Write-Host "================================"
Write-Host " WiFiOTA installer"
Write-Host "================================"
Write-Host ""

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SourceFile = Join-Path $ScriptDir "platform.local.txt"

# --------------------------------------------------
# Arduino data directory
# --------------------------------------------------

$ArduinoData = Join-Path $env:LOCALAPPDATA "Arduino15"

Write-Host "Arduino data directory:"
Write-Host "  $ArduinoData"
Write-Host ""

if (-not (Test-Path $ArduinoData)) {
    Write-Host "Error: Arduino data directory not found."
    Write-Host ""
    Write-Host "Start Arduino IDE and install the Arduino UNO R4 board package first."
    exit 1
}

# --------------------------------------------------
# Find Renesas core
# --------------------------------------------------

$CoreRoot = Join-Path `
    $ArduinoData `
    "packages\arduino\hardware\renesas_uno"

if (-not (Test-Path $CoreRoot)) {
    Write-Host "Error: Arduino Renesas core not found."
    Write-Host ""
    Write-Host "Install 'Arduino UNO R4 Boards' from Boards Manager."
    exit 1
}

$Versions = Get-ChildItem $CoreRoot -Directory |
    Where-Object {
        $_.Name -match '^\d+\.\d+\.\d+'
    } |
    Sort-Object {
        [version]$_.Name
    }

if ($Versions.Count -eq 0) {
    Write-Host "Error: No Renesas core versions found."
    exit 1
}

$CoreDir = $Versions[-1].FullName
$CoreVersion = $Versions[-1].Name

Write-Host "Renesas core:"
Write-Host "  version: $CoreVersion"
Write-Host "  path:    $CoreDir"
Write-Host ""

# --------------------------------------------------
# Check arduinoOTA
# --------------------------------------------------

$ArduinoOTARoot = Join-Path `
    $ArduinoData `
    "packages\arduino\tools\arduinoOTA"

if (-not (Test-Path $ArduinoOTARoot)) {
    Write-Host "Error: arduinoOTA tool not found."
    exit 1
}

$OTAVersions = Get-ChildItem $ArduinoOTARoot -Directory |
    Where-Object {
        $_.Name -match '^\d+\.\d+\.\d+'
    } |
    Sort-Object {
        [version]$_.Name
    }

if ($OTAVersions.Count -eq 0) {
    Write-Host "Error: No arduinoOTA versions found."
    exit 1
}

$OTAVersion = $OTAVersions[-1].Name

$ArduinoOTABin = Join-Path `
    $ArduinoOTARoot `
    "$OTAVersion\bin\arduinoOTA.exe"

if (-not (Test-Path $ArduinoOTABin)) {
    Write-Host "Error: arduinoOTA executable not found:"
    Write-Host "  $ArduinoOTABin"
    exit 1
}

Write-Host "arduinoOTA:"
Write-Host "  version: $OTAVersion"
Write-Host ""

# --------------------------------------------------
# Check source file
# --------------------------------------------------

if (-not (Test-Path $SourceFile)) {
    Write-Host "Error: platform.local.txt not found:"
    Write-Host "  $SourceFile"
    exit 1
}

# --------------------------------------------------
# Install platform.local.txt
# --------------------------------------------------

$TargetFile = Join-Path $CoreDir "platform.local.txt"

if (Test-Path $TargetFile) {

    Write-Host "platform.local.txt already exists:"
    Write-Host "  $TargetFile"
    Write-Host ""

    $SourceHash = (Get-FileHash $SourceFile -Algorithm SHA256).Hash
    $TargetHash = (Get-FileHash $TargetFile -Algorithm SHA256).Hash

    if ($SourceHash -eq $TargetHash) {
        Write-Host "Configuration is already up to date."
        Write-Host ""
        Write-Host "Nothing to do."
        exit 0
    }

    Write-Host "Warning: Existing platform.local.txt is different."
    Write-Host ""
    Write-Host "The existing file will NOT be overwritten."
    Write-Host ""

    exit 0
}

Copy-Item $SourceFile $TargetFile

Write-Host "Installed:"
Write-Host "  $TargetFile"
Write-Host ""

Write-Host "================================"
Write-Host " WiFiOTA setup completed"
Write-Host "================================"