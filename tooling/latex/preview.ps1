# Windows 本機預覽。上游的固定版本容器檢查仍由 make check 執行。
param([string]$TexBin = "$env:LOCALAPPDATA\MAX-phase\TinyTeX-2025\bin\windows")

$ErrorActionPreference = 'Stop'
$previousPath = $env:PATH
Push-Location (Join-Path $PSScriptRoot '..\..')
try {
    if (Test-Path -LiteralPath $TexBin -PathType Container) {
        $env:PATH = "$TexBin;$previousPath"
    }
    foreach ($tool in 'python', 'latexmk', 'lualatex', 'biber') {
        Get-Command $tool -ErrorAction Stop | Out-Null
    }
    foreach ($name in 'times', 'timesbd', 'timesi', 'timesbi', 'kaiu') {
        $group = if ($name -eq 'kaiu') { 'cjk' } else { 'times' }
        $folder = "thesis/assets/fonts/$group"
        if (-not (Test-Path -LiteralPath "$folder/$name.ttf")) {
            New-Item -ItemType Directory -Force -Path $folder | Out-Null
            Copy-Item -LiteralPath "$env:WINDIR\Fonts\$name.ttf" -Destination "$folder/$name.ttf"
        }
    }
    latexmk -g -jobname=thesis -outdir=build -auxdir=build main.tex
    if ($LASTEXITCODE) { throw '編譯失敗，請查看 build/thesis.log。' }
    python -m tooling.qa.checks.layout --fls build/thesis.fls
    if ($LASTEXITCODE) { throw '編譯來源檢查失敗。' }
    python -m tooling.qa.checks.log --log build/thesis.log --warnings-output build/qa/log-warnings.txt
    if ($LASTEXITCODE) { throw '編譯紀錄檢查失敗。' }

    New-Item -ItemType Directory -Force -Path thesis/out | Out-Null
    Copy-Item -LiteralPath build/thesis.pdf -Destination thesis/out/thesis.pdf
    Write-Output '已更新 thesis/out/thesis.pdf'
}
finally {
    $env:PATH = $previousPath
    Pop-Location
}
