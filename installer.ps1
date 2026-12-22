$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$root = $PSScriptRoot
$companion = Join-Path $root 'companion'
$local = Join-Path $companion 'node'

function Test-Node($exe) {
  if (-not $exe -or -not (Test-Path -LiteralPath $exe)) { return $false }
  try { return [int]((& $exe -p 'process.versions.node').Split('.')[0]) -ge 20 } catch { return $false }
}

try {
  # Stop an older companion (only if the port is held by node).
  $port = 45721
  try { $port = [int](Get-Content (Join-Path $companion 'config.json') -Raw | ConvertFrom-Json).port } catch {}
  Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue |
    ForEach-Object { Get-Process -Id $_.OwningProcess } |
    Where-Object { $_.ProcessName -eq 'node' } | Stop-Process -Force

  Write-Host '[1/4] Checking Node.js...'
  $node = Join-Path $local 'node.exe'
  if (-not (Test-Node $node)) {
    $node = (Get-Command node.exe -ErrorAction SilentlyContinue | Select-Object -First 1).Source
    $hasNpm = $node -and (Test-Path (Join-Path (Split-Path $node) 'npm.cmd'))
    if (-not (Test-Node $node) -or -not $hasNpm) {
      Write-Host '      Downloading portable Node.js 22 from nodejs.org...'
      $arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'arm64' } else { 'x64' }
      $base = 'https://nodejs.org/dist/latest-v22.x'
      $sums = (Invoke-WebRequest "$base/SHASUMS256.txt" -UseBasicParsing).Content
      if ($sums -notmatch "([0-9a-f]{64})\s+(node-v[\d.]+-win-$arch)\.zip") { throw 'Node.js download not found.' }
      $hash = $Matches[1]; $name = $Matches[2]
      $zip = Join-Path $env:TEMP "$name.zip"
      Invoke-WebRequest "$base/$name.zip" -OutFile $zip -UseBasicParsing
      if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $hash) { throw 'Download is corrupted. Run the installer again.' }
      $tmp = Join-Path $env:TEMP "bdp-$([guid]::NewGuid())"
      Expand-Archive $zip $tmp
      if (Test-Path $local) { Remove-Item $local -Recurse -Force }
      Move-Item (Join-Path $tmp $name) $local
      Remove-Item $zip, $tmp -Recurse -Force
      $node = Join-Path $local 'node.exe'
    }
  }

  Write-Host '[2/4] Installing dependencies...'
  $env:Path = "$(Split-Path $node);$env:Path"
  Push-Location $companion
  & (Join-Path (Split-Path $node) 'npm.cmd') ci --omit=dev --no-audit --no-fund
  if ($LASTEXITCODE -ne 0) { throw 'npm failed. Check your internet connection.' }
  Pop-Location

  Write-Host '[3/4] Adding to Windows startup...'
  $link = (New-Object -ComObject WScript.Shell).CreateShortcut(
    (Join-Path ([Environment]::GetFolderPath('Startup')) 'Brave Discord Presence.lnk'))
  $link.TargetPath = Join-Path $companion 'start.portable.bat'
  $link.WorkingDirectory = $companion
  $link.WindowStyle = 7
  $link.Save()

  Write-Host '[4/4] Starting the companion...'
  Start-Process (Join-Path $companion 'start.portable.bat') -WindowStyle Hidden

  $ext = Join-Path $root 'extension'
  Set-Clipboard $ext
  Write-Host ''
  Write-Host 'Done. One manual step remains (Brave does not let installers add it):' -ForegroundColor Green
  Write-Host '  1. In Brave, open brave://extensions and turn on Developer mode.'
  Write-Host '  2. Click "Load unpacked" and paste this path (already copied):'
  Write-Host "     $ext"
  Write-Host '  Updating? Just click the reload icon on the extension.'
  Write-Host 'Keep this folder where it is; startup points to it.'
} catch {
  Write-Host "Install failed: $($_.Exception.Message)" -ForegroundColor Red
}
