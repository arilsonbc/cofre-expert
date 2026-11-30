param([string]$Zig='zig',[switch]$Publicar)
$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
 # Sem -Publicar, o binario distribuido em bin/ e o SHA256SUMS.txt nao mudam.
 $pasta=if($Publicar){'bin'}else{'out'}
 $exe="$pasta/cofre-expert.exe"
 New-Item -ItemType Directory -Force $pasta | Out-Null
 & $Zig cc -target x86_64-windows-gnu -O2 -s src/cofre.c -o $exe
 if ($LASTEXITCODE -ne 0) { throw 'Falha na compilacao' }
 if ($Publicar) {
  $hash=(Get-FileHash -Algorithm SHA256 $exe).Hash.ToLowerInvariant()
  [IO.File]::WriteAllText((Join-Path $PSScriptRoot 'SHA256SUMS.txt'),"$hash  $exe`n")
 }
 Write-Host "Gerado: $exe"
} finally { Pop-Location }
