# Install Multi-Agent Factory into the current project (default: .\.agent-team).
# Usage (file):  ./install.ps1 [dir] [-Force]
# Usage (pipe):  irm <url>/install.ps1 | iex
# Env: MAF_URL (zip URL or local path), MAF_DIR, MAF_FORCE=1
$ErrorActionPreference = "Stop"

$Dest = if ($env:MAF_DIR -and $env:MAF_DIR.Trim()) { $env:MAF_DIR } else { ".agent-team" }
$Url = if ($env:MAF_URL -and $env:MAF_URL.Trim()) { $env:MAF_URL } else { "https://github.com/MatheusBorgez/multi-agent-factory/releases/latest/download/multi-agent-factory.zip" }
$Force = ($env:MAF_FORCE -eq "1")

if ($args) {
    for ($i = 0; $i -lt $args.Count; $i++) {
        $a = [string]$args[$i]
        if ($a -eq "-Force" -or $a -eq "--force") { $Force = $true }
        elseif ($a -eq "-Dir" -or $a -eq "--dir") {
            $i++
            if ($i -ge $args.Count) { throw "install.ps1: -Dir needs a path" }
            $Dest = [string]$args[$i]
        }
        elseif ($a -notlike "-*") { $Dest = $a }
        else { throw "install.ps1: unknown option: $a" }
    }
}

function Test-DirNonEmpty([string]$Path) {
    return (Test-Path -LiteralPath $Path) -and (Get-Item -LiteralPath $Path).PSIsContainer -and (@(Get-ChildItem -LiteralPath $Path -Force | Select-Object -First 1).Count -gt 0)
}

if ((Test-Path -LiteralPath $Dest) -and -not (Get-Item -LiteralPath $Dest).PSIsContainer) {
    throw "install.ps1: $Dest exists and is not a directory"
}

if ((Test-DirNonEmpty $Dest) -and -not $Force) {
    throw "install.ps1: $Dest already exists and is not empty (pass -Force to replace)"
}

$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("maf-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $Tmp | Out-Null
try {
    $Zip = Join-Path $Tmp "multi-agent-factory.zip"
    if (Test-Path -LiteralPath $Url) {
        Copy-Item -LiteralPath $Url -Destination $Zip
    } elseif ($Url -like "file://*") {
        $src = $Url -replace "^file://", ""
        Copy-Item -LiteralPath $src -Destination $Zip
    } else {
        Invoke-WebRequest -Uri $Url -OutFile $Zip -UseBasicParsing
    }
    if (-not (Test-Path -LiteralPath $Zip) -or ((Get-Item -LiteralPath $Zip).Length -le 0)) {
        throw "install.ps1: download produced an empty file"
    }

    $Extract = Join-Path $Tmp "extract"
    New-Item -ItemType Directory -Path $Extract | Out-Null
    Expand-Archive -LiteralPath $Zip -DestinationPath $Extract -Force

    $Top = @(Get-ChildItem -LiteralPath $Extract -Force)
    $Src = $Extract
    if ($Top.Count -eq 1 -and $Top[0].PSIsContainer) {
        $Src = $Top[0].FullName
    }

    if (Test-DirNonEmpty $Dest) {
        Remove-Item -LiteralPath $Dest -Recurse -Force
    }
    New-Item -ItemType Directory -Path $Dest -Force | Out-Null
    Get-ChildItem -LiteralPath $Src -Force | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $Dest $_.Name) -Recurse -Force
    }

    $Agents = Join-Path $Dest "AGENTS.md"
    if (-not (Test-Path -LiteralPath $Agents)) {
        throw "install.ps1: extract succeeded but AGENTS.md is missing in $Dest"
    }

    Write-Host "Installed Multi-Agent Factory into $Dest"
    Write-Host "Next: open your AI and say 'set up my team' (describe how you work)."
}
finally {
    if (Test-Path -LiteralPath $Tmp) { Remove-Item -LiteralPath $Tmp -Recurse -Force }
}
