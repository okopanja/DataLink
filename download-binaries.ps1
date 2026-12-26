<#
.SYNOPSIS
    Downloads a dcs-lua-bundle release and extracts it to Scripts\Hooks\External\binaries.
.DESCRIPTION
    The existing binaries folder is replaced. Close DCS first, as it locks the loaded DLLs.
.PARAMETER KeepArchiveIn
    Directory that receives a copy of the downloaded zip, e.g. to verify its attestation.
.EXAMPLE
    .\download-binaries.ps1
.EXAMPLE
    .\download-binaries.ps1 -Version v0.1.0
#>
[CmdletBinding()]
param(
    [ValidatePattern('^v\d+\.\d+\.\d+$')]
    [string]$Version = 'v0.1.4',

    [string]$KeepArchiveIn
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$asset = "dcs-lua-bundle-$($Version.TrimStart('v'))-windows-x64.zip"
$url = "https://github.com/okopanja/dcs-lua-bundle/releases/download/$Version/$asset"
$destination = [IO.Path]::Combine($PSScriptRoot, 'Scripts', 'Hooks', 'External', 'binaries')
$temp = Join-Path ([IO.Path]::GetTempPath()) "dcs-lua-bundle-$([guid]::NewGuid())"

New-Item -ItemType Directory -Path $temp | Out-Null
try {
    $archive = Join-Path $temp $asset
    $extracted = Join-Path $temp 'binaries'
    Write-Host "Downloading $url"
    Invoke-WebRequest -Uri $url -OutFile $archive -UseBasicParsing
    if ($KeepArchiveIn) {
        New-Item -ItemType Directory -Path $KeepArchiveIn -Force | Out-Null
        Copy-Item -LiteralPath $archive -Destination $KeepArchiveIn
    }
    Expand-Archive -LiteralPath $archive -DestinationPath $extracted

    # Replaced only after a successful download, so files from another version do not linger.
    if (Test-Path -LiteralPath $destination) {
        Remove-Item -LiteralPath $destination -Recurse -Force
    }
    New-Item -ItemType Directory -Path (Split-Path $destination) -Force | Out-Null
    Copy-Item -LiteralPath $extracted -Destination $destination -Recurse
}
finally {
    Remove-Item -LiteralPath $temp -Recurse -Force
}

Write-Host "Extracted $Version to $destination"
