$tfm = 'net8.0'
$lib = Join-Path $PSScriptRoot "lib/$tfm"

# Load dependencies first (order can help)
Get-ChildItem $lib -Filter 'itext*.dll' -ErrorAction SilentlyContinue | ForEach-Object { Add-Type -Path $_.FullName }
Add-Type -Path (Join-Path $lib 'BouncyCastle.Crypto.dll') -ErrorAction SilentlyContinue
Get-ChildItem $lib -Filter 'Microsoft.Extensions.*.dll' -ErrorAction SilentlyContinue | ForEach-Object { Add-Type -Path $_.FullName }
Add-Type -Path (Join-Path $lib 'Newtonsoft.Json.dll') -ErrorAction SilentlyContinue

# Your assemblies
Add-Type -Path (Join-Path $lib 'ReceiptParser.dll')   -ErrorAction Stop
Add-Type -Path (Join-Path $lib 'ReceiptCmdlet.dll')   -ErrorAction Stop

Export-ModuleMember -Cmdlet * -Function *
