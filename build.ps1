# Checks, tests and builds Bkey into build\, plus the installer when Inno Setup 6 is there.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
function Invoke-Tool { & $args[0] $args[1..($args.Count - 1)]; if ($LASTEXITCODE) { throw "$($args[0]) failed: $LASTEXITCODE" } }

if (-not $env:BLOOD_CC) { $env:BLOOD_CC = "$env:ProgramFiles\LLVM\bin\clang.exe" }
$version = [regex]::Match([IO.File]::ReadAllText("$PSScriptRoot\package.blood"), 'version: "([^"]+)"').Groups[1].Value

Invoke-Tool blood check
Invoke-Tool blood test --engine native --release
New-Item -ItemType Directory -Force build | Out-Null
Invoke-Tool blood build bkey.main -o build/Bkey.exe

# The exe needs this DLL, which Windows lacks; Microsoft allows shipping it beside the exe.
$runtime = Get-ChildItem "$env:ProgramFiles\Microsoft Visual Studio\*\*\VC\Redist\MSVC\*\x64\*.CRT\vcruntime140.dll", `
    "${env:ProgramFiles(x86)}\Microsoft Visual Studio\*\*\VC\Redist\MSVC\*\x64\*.CRT\vcruntime140.dll" -ErrorAction SilentlyContinue |
    Sort-Object { $_.VersionInfo.FileVersionRaw } | Select-Object -Last 1
if (-not $runtime) { throw 'vcruntime140.dll not found: install Visual Studio Build Tools (C++)' }
Copy-Item $runtime.FullName build\vcruntime140.dll -Force
Compress-Archive build\Bkey.exe, build\vcruntime140.dll "build\Bkey-$version-portable.zip" -Force

$iscc = "${env:ProgramFiles(x86)}", $env:ProgramFiles, "$env:LOCALAPPDATA\Programs" |
    ForEach-Object { "$_\Inno Setup 6\ISCC.exe" } | Where-Object { Test-Path $_ } | Select-Object -First 1
if ($iscc) { Invoke-Tool $iscc /Q "/DAppVersion=$version" installer\bkey.iss } else { Write-Warning 'No installer: Inno Setup 6 is missing' }
Write-Host "Built Bkey $version in build\"
