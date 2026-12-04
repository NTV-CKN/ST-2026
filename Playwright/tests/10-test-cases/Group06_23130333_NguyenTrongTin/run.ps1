$ErrorActionPreference = 'Stop'
$runner = Join-Path $PSScriptRoot '..\run-cases.ps1'
& powershell -NoProfile -ExecutionPolicy Bypass -File $runner -Member NguyenTrongTin
exit $LASTEXITCODE
