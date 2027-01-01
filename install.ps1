# Usage: .\install.ps1 [-Target claude|codex|cursor|gemini|all] [-Project DIR] [-Uninstall]
# Copyright 2027 Mr. Joe. Apache-2.0.
param(
  [ValidateSet('claude','codex','cursor','gemini','all')][string]$Target = 'all',
  [string]$Project = $HOME,
  [switch]$Uninstall
)
$ErrorActionPreference = 'Stop'
$dirs = @{ claude = '.claude/skills'; codex = '.agents/skills'; cursor = '.cursor/skills'; gemini = '.gemini/skills' }
$list = if ($Target -eq 'all') { $dirs.Values } else { @($dirs[$Target]) }
$src = Join-Path (Join-Path $PSScriptRoot 'plugin') 'skills'
foreach ($d in $list) {
  $dest = Join-Path $Project $d
  foreach ($s in Get-ChildItem $src -Directory) {
    $to = Join-Path $dest $s.Name
    if ($Uninstall) {
      foreach ($f in Get-ChildItem $s.FullName -Filter *.md) { Remove-Item (Join-Path $to $f.Name) -ErrorAction SilentlyContinue }
      if ((Test-Path $to) -and -not (Get-ChildItem $to -Force)) { Remove-Item $to }
      continue
    }
    New-Item -ItemType Directory -Force $to | Out-Null
    Copy-Item (Join-Path $s.FullName '*.md') $to -Force
  }
  Write-Host "$(if ($Uninstall) {'removed'} else {'installed'}) -> $dest"
}
