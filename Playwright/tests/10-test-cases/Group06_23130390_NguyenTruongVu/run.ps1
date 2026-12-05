param(
  [Alias('Cases', 'Id')]
  [string[]]$Case,
  [Alias('DryRun')]
  [switch]$List
)

$ErrorActionPreference = 'Stop'
$runner = Join-Path $PSScriptRoot '..\run-cases.ps1'
$runnerArgs = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $runner, '-Member', 'NguyenTruongVu')
if ($Case) {
  $runnerArgs += '-Case'
  $runnerArgs += $Case
}
if ($List) {
  $runnerArgs += '-List'
}
& powershell @runnerArgs
exit $LASTEXITCODE
