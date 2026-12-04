$ErrorActionPreference = "Stop"

# Builds every CV variant (main-*.tex) and copies the PDFs to the repository root:
#   TiagoSilva_CV_FullStack.pdf, TiagoSilva_CV_DevOps.pdf, TiagoSilva_CV_Security.pdf
# cvTiagoSilva.pdf (the old shared link) is kept as a copy of the DevOps variant.
# Each variant must stay on ONE page: the script stops if one does not.

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$repo = Split-Path -Parent $root
$variants = [ordered]@{ "fullstack" = "FullStack"; "devops" = "DevOps"; "security" = "Security" }

Push-Location $root
try {
    New-Item -ItemType Directory -Force -Path "build" | Out-Null

    foreach ($v in $variants.Keys) {
        $tex = "main-$v.tex"
        Write-Host "Compiling $tex ..."
        pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build $tex | Out-Null
        pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build $tex | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "pdflatex failed for $tex (see build\main-$v.log)" }

        # The log wraps long lines at 79 chars, so join them before looking for "(N pages".
        $log = (Get-Content "build\main-$v.log") -join ""
        if ($log -notmatch "Output written on .*?\((\d+) pages?") { throw "No PDF written for $tex" }
        if ($Matches[1] -ne "1") { throw "$tex has $($Matches[1]) pages, must be 1 (see build\main-$v.log)" }
        if ($log -match "Overfull") { Write-Warning "$tex has Overfull boxes (see build\main-$v.log)" }

        $out = Join-Path $repo ("TiagoSilva_CV_" + $variants[$v] + ".pdf")
        Copy-Item -Force "build\main-$v.pdf" $out
        Write-Host "  -> $out"
    }

    Copy-Item -Force (Join-Path $repo "TiagoSilva_CV_DevOps.pdf") (Join-Path $repo "cvTiagoSilva.pdf")
    Write-Host "  -> $(Join-Path $repo 'cvTiagoSilva.pdf') (copy of DevOps)"
}
finally {
    Pop-Location
}
