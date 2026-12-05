# The ROSA plugin's library tools (docs/RELEASE-PLAN.md, R6). Claude Code (the plugin's .mcp.json) and Codex or the
# ChatGPT desktop app (its mcp.json) start this as
#   powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File <plugin>\server\rosa-library.ps1
# PowerShell 5.1 is on every Windows 10 and 11, so this runs before ROSA Library (and its Python) is installed.
#
# With ROSA Library installed, it hands this connection to the app's fixed command
# %LOCALAPPDATA%\ROSA-Retrieval\bin\rosa-mcp.cmd (written by setup-runtime.ps1), which inherits stdin and stdout as
# they are: the plugin carries no copy of the bridge, so the tools are always the installed app's own.
# Without it, it answers as a small MCP server whose tools say plainly that ROSA Library is not installed and give the
# install line, so the skill goes on to its next source. tools.json (the tool list of the bridge the plugin was built
# with) and fallback.json (the install line) are written beside this file by scripts/build_marketplace.py.
$ErrorActionPreference = 'Stop'
$base = Join-Path $env:LOCALAPPDATA 'ROSA-Retrieval'
$bridge = Join-Path $base 'bin\rosa-mcp.cmd'

function Get-RosaState {
 # 'installed', 'broken' (the command is there but the Python it runs is not) or 'missing'.
 if (-not (Test-Path -LiteralPath $bridge -PathType Leaf)) { return 'missing' }
 try {
  $info = Get-Content -LiteralPath (Join-Path $base 'runtime\runtime.json') -Raw -Encoding UTF8 | ConvertFrom-Json
  if ($info.python_exe -and (Test-Path -LiteralPath ([string]$info.python_exe) -PathType Leaf)) { return 'installed' }
 } catch { }
 return 'broken'
}

$state = Get-RosaState
if ($state -eq 'installed') {
 # cmd /s strips only the outer quotes, so a user folder with spaces or & still names the one file.
 $psi = New-Object System.Diagnostics.ProcessStartInfo
 $psi.FileName = $env:ComSpec
 $psi.Arguments = '/d /s /c ""' + $bridge + '""'
 $psi.UseShellExecute = $false
 $p = [System.Diagnostics.Process]::Start($psi)
 $p.WaitForExit()
 exit $p.ExitCode
}

$fallback = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'fallback.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$toolsResult = (Get-Content -LiteralPath (Join-Path $PSScriptRoot 'tools.json') -Raw -Encoding UTF8).Trim()
$line = [string]$fallback.install_line
if ($state -eq 'broken') {
 $text = "ROSA Library is installed on this PC, but its Python runtime is missing, so its library and toolbox tools cannot run. " +
  "Ask the user to repair it by running the install line again in PowerShell (their books, index and notes are kept):  $line  " +
  "then to start a new session here. Do not run it yourself: it downloads and runs the installer. " +
  "Tell the user plainly that their own books were not searched, so nothing in your answer comes from them. " +
  "Until then, continue with the next source in the skill's source order."
 $statusText = ConvertTo-Json -Compress -InputObject ([ordered]@{ rosa_library = 'installed, runtime missing'; installed = $true; ready = $false; message = $text })
} else {
 $text = "ROSA Library is not installed on this PC, so the library and toolbox tools cannot run; the ROSA skill works without them. " +
  "ROSA Library is a free Windows app (Windows 10 or 11, no administrator rights) that searches the user's own books. " +
  "If the user wants it, they install it by running this line in PowerShell:  $line  " +
  "then start a new session here. Do not run it yourself: it downloads and runs the installer. " +
  "Tell the user plainly that their own books were not searched, so nothing in your answer comes from them. " +
  "Until then, continue with the next source in the skill's source order."
 $statusText = ConvertTo-Json -Compress -InputObject ([ordered]@{ rosa_library = 'not installed'; installed = $false; ready = $false; message = $text })
}

$utf8 = New-Object System.Text.UTF8Encoding $false
$reader = New-Object System.IO.StreamReader([Console]::OpenStandardInput(), $utf8)
$out = [Console]::OpenStandardOutput()
function Send-Line([string]$json) { $b = $utf8.GetBytes($json + "`n"); $out.Write($b, 0, $b.Length); $out.Flush() }
function ConvertTo-JsonText($value) { ConvertTo-Json -InputObject $value -Compress }

while ($null -ne ($req = $reader.ReadLine())) {
 if (-not $req.Trim()) { continue }
 try { $msg = ConvertFrom-Json -InputObject $req } catch {
  Send-Line '{"jsonrpc":"2.0","id":null,"error":{"code":-32700,"message":"Parse error"}}'; continue }
 if (-not ($msg.PSObject.Properties.Name -contains 'id')) { continue }   # a notification: no answer
 $id = ConvertTo-JsonText $msg.id
 $result = $null
 switch ([string]$msg.method) {
  'initialize' {
   $pv = '2025-06-18'
   if ($msg.params -and $msg.params.protocolVersion) { $pv = [string]$msg.params.protocolVersion }
   $result = '{"protocolVersion":' + (ConvertTo-JsonText $pv) + ',"capabilities":{"tools":{}},"serverInfo":{"name":"rosa-library","version":' +
    (ConvertTo-JsonText ([string]$fallback.version)) + '},"instructions":' + (ConvertTo-JsonText $text) + '}'
  }
  'ping' { $result = '{}' }
  'tools/list' { $result = $toolsResult }
  'tools/call' {
   # library_status answers the question it is asked (what state ROSA Library is in), so it is not an error; every
   # other tool could not do its work, so it is one.
   if ($msg.params -and [string]$msg.params.name -eq 'library_status') {
    $result = '{"content":[{"type":"text","text":' + (ConvertTo-JsonText $statusText) + '}],"isError":false}'
   } else {
    $result = '{"content":[{"type":"text","text":' + (ConvertTo-JsonText $text) + '}],"isError":true}'
   }
  }
 }
 if ($null -eq $result) {
  Send-Line ('{"jsonrpc":"2.0","id":' + $id + ',"error":{"code":-32601,"message":"Method not found"}}')
 } else {
  Send-Line ('{"jsonrpc":"2.0","id":' + $id + ',"result":' + $result + '}')
 }
}
