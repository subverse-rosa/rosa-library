# Puts the ROSA plugin into Google Antigravity (docs/RELEASE-PLAN.md, R6). Users run it with
#   irm https://raw.githubusercontent.com/subverse-rosa/rosa-library/main/plugins/antigravity/install.ps1 | iex
# It needs neither Git nor Antigravity's command line (agy plugin install needs both). It downloads the releases
# repository's files and copies its plugins/antigravity/rosa folder to %USERPROFILE%\.gemini\config\plugins\rosa, the
# folder Antigravity reads plugins from. Run again, it updates the plugin. It changes nothing else.
& {
 param([string]$Zip, [string]$Plugins = (Join-Path $env:USERPROFILE '.gemini\config\plugins'))
 $ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
 function Get-PluginInfo([string]$folder) {
  try { Get-Content -LiteralPath (Join-Path $folder 'plugin.json') -Raw -Encoding UTF8 | ConvertFrom-Json } catch { $null }
 }
 $target = Join-Path $Plugins 'rosa'
 if ((Test-Path -LiteralPath $target) -and (Get-PluginInfo $target).name -ne 'rosa') {
  throw "$target is there but is not the ROSA plugin. Nothing was changed."
 }
 # Work beside the plugins folder, on the same disk, so putting the new folder in place is a rename. Antigravity does not
 # read it there.
 $parent = Split-Path -Parent $Plugins
 New-Item -ItemType Directory -Force -Path $Plugins | Out-Null
 $work = Join-Path $parent ('rosa-install-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
 New-Item -ItemType Directory -Path $work | Out-Null
 try {
  if (-not $Zip) {
   $Zip = Join-Path $work 'rosa.zip'
   [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
   Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/subverse-rosa/rosa-library/archive/refs/heads/main.zip' -OutFile $Zip
  }
  $new = Join-Path $work 'new'
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  $archive = [IO.Compression.ZipFile]::OpenRead($Zip)
  try {
   foreach ($e in $archive.Entries) {
    if ($e.FullName -notmatch '^[^/]+/plugins/antigravity/rosa/(.+[^/])$') { continue }
    $rel = $Matches[1]
    if ($rel -match '(^|[\\/])\.\.([\\/]|$)|:') { throw "The download holds an unsafe file name: $rel" }
    $to = Join-Path $new ($rel -replace '/', '\')
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $to) | Out-Null
    [IO.Compression.ZipFileExtensions]::ExtractToFile($e, $to)
   }
  } finally { $archive.Dispose() }
  $info = Get-PluginInfo $new
  if ($info.name -ne 'rosa' -or -not (Test-Path -LiteralPath (Join-Path $new 'skills\rosa\SKILL.md'))) {
   throw 'The download does not hold the ROSA plugin for Antigravity. Nothing was changed.'
  }
  # A personal toolbox someone keeps inside the skill folder is their work: it goes along.
  $toolbox = 'skills\rosa\references\user_toolbox.md'
  if (Test-Path -LiteralPath (Join-Path $target $toolbox)) { Copy-Item -LiteralPath (Join-Path $target $toolbox) -Destination (Join-Path $new $toolbox) }
  $old = Join-Path $work 'old'
  if (Test-Path -LiteralPath $target) {
   try { Move-Item -LiteralPath $target -Destination $old } catch { throw "The installed plugin is in use. Close Antigravity and run this again. ($_)" }
  }
  try { Move-Item -LiteralPath $new -Destination $target } catch {
   if (Test-Path -LiteralPath $old) { Move-Item -LiteralPath $old -Destination $target }
   throw
  }
  Write-Host "ROSA $($info.version) is in Antigravity: $target"
  Write-Host 'Restart Antigravity, or start a new agy session, to use it.'
 } finally { Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue }
} @args
