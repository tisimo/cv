$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $root

try {
    if (Test-Path "build") {
        Remove-Item -Recurse -Force "build"
    }

    New-Item -ItemType Directory -Force -Path "build" | Out-Null

    Write-Host "Compiling main.tex with pdflatex..."
    pdflatex -interaction=nonstopmode -output-directory=build main.tex
    pdflatex -interaction=nonstopmode -output-directory=build main.tex

    Copy-Item -Force "build\main.pdf" "main.pdf"
    Write-Host ""
    Write-Host "PDF generated at: $root\main.pdf"
}
finally {
    Pop-Location
}
