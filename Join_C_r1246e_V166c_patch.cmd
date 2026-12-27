<# : cmd part (for PowerShell this line opens a comment)
@echo off
cd /d "%~dp0"
set "JOIN_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ((Get-Content -LiteralPath '%~f0' -Encoding UTF8) -join [char]10)"
echo.
pause
exit /b
#>

$ErrorActionPreference = 'Stop'
function T([string]$s) { return [regex]::Unescape($s) }
$dir = $env:JOIN_DIR
$out = 'C_r1246e_V166c_patch.zip'
$total = 32413135
$hash = '9184E863BF0D3C55ACD40D51B204A89413DB5F461045D64E167FF442AD88CCD5'
$parts = @(
    @('C_r1246e_V166c_patch.zip.part01of02', 25165824, '88DF86EE351634F712278FAAD536454CAE533B69CBA0FBF58C00E71FA507E496'),
    @('C_r1246e_V166c_patch.zip.part02of02', 7247311, '6500A3EA411BE3D87570613345F0FE82865BEC8CD5D3B3FFCBE598E5B536AB8A')
)
Write-Host ((T '\u6b63\u5728\u68c0\u67e5 2 \u4efd\u6587\u4ef6'))
$bad = @()
foreach ($p in $parts) {
    $f = Join-Path $dir $p[0]
    if (-not (Test-Path -LiteralPath $f)) { $bad += ((T '\u7f3a\u8fd9\u4e00\u4efd\uff08\u8bf7\u4e0b\u8f7d\u5230\u8fd9\u4e2a\u6587\u4ef6\u5939\uff09  ') + $p[0]); continue }
    if ((Get-Item -LiteralPath $f).Length -ne $p[1] -or (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash -ne $p[2]) { $bad += ((T '\u8fd9\u4e00\u4efd\u574f\u4e86\uff08\u8bf7\u5220\u6389\u540e\u91cd\u65b0\u4e0b\u8f7d\uff09  ') + $p[0]) }
}
if ($bad.Count -gt 0) { foreach ($b in $bad) { Write-Host ('   ' + $b) }; Write-Host ((T '\u5f04\u597d\u4e0a\u9762\u8fd9\u51e0\u4efd\u540e\uff0c\u518d\u53cc\u51fb\u4e00\u6b21\u8fd9\u4e2a\u6587\u4ef6\u3002')); exit 1 }
$target = Join-Path $dir $out
$w = [System.IO.File]::Create($target)
try { foreach ($p in $parts) { $r = [System.IO.File]::OpenRead((Join-Path $dir $p[0])); try { $r.CopyTo($w) } finally { $r.Close() } } } finally { $w.Close() }
if ((Get-Item -LiteralPath $target).Length -ne $total -or (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash -ne $hash) { Write-Host ((T '\u5408\u8d77\u6765\u4ee5\u540e\u4e0d\u5bf9\uff0c\u8bf7\u628a\u8fd9\u4e2a\u6587\u4ef6\u5939\u7684\u622a\u56fe\u53d1\u7ed9 Claude\u3002')); exit 2 }
Write-Host ((T '\u5408\u5e76\u597d\u4e86\uff0c\u54c8\u5e0c\u4e5f\u5bf9  ') + $out)
Write-Host ((T '\u5206\u5377\u6587\u4ef6\u53ef\u4ee5\u5220\u6389\u4e86\u3002'))
