$csc = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$src = Join-Path $PSScriptRoot 'FuelDex.cs'
$ico = Join-Path $PSScriptRoot 'fueldex.ico'
$out = Join-Path $PSScriptRoot 'FuelDex.exe'
& $csc /nologo /target:winexe /optimize /utf8output /win32icon:$ico /out:$out /r:System.dll /r:System.Drawing.dll /r:System.Windows.Forms.dll $src
if ($LASTEXITCODE -eq 0) {
    Write-Host "Build succeeded: $out" -ForegroundColor Green
} else {
    Write-Error "Build failed."
}
