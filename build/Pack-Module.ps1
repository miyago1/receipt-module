param(
  [string]$Configuration = "Release",
  [string]$Tfm = "net8.0"
)

$repo   = Split-Path -Parent $PSCommandPath
$cmdOut = Join-Path $repo "src/ReceiptCmdlet/bin/$Configuration/$Tfm"
$modLib = Join-Path $repo "module/BBH.Receipt/lib/$Tfm"

if (-not (Test-Path $cmdOut)) {
  throw "Build output not found: $cmdOut. Run: dotnet build -c $Configuration"
}

if (Test-Path $modLib) { Remove-Item $modLib -Recurse -Force }
New-Item -ItemType Directory -Path $modLib | Out-Null

Copy-Item "$cmdOut/*.dll" $modLib -Force
# prune things you should not ship:
Remove-Item (Join-Path $modLib 'System.Management.Automation.dll') -ErrorAction SilentlyContinue
