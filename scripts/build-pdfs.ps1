# Rebuilds resumes/pdf/*.pdf from resumes/*.tex using Tectonic (https://tectonic-typesetting.github.io).
# Usage (from repo root):  powershell -ExecutionPolicy Bypass -File scripts\build-pdfs.ps1
# If you have pdflatex/latexmk instead, compile resumes\*.tex there and copy the PDFs to resumes\pdf\.
$ErrorActionPreference = 'Stop'

$tectonic = (Get-Command tectonic -ErrorAction SilentlyContinue).Source
if (-not $tectonic) { $tectonic = Join-Path $env:TEMP 'tectonic\tectonic.exe' }
if (-not (Test-Path $tectonic)) { throw 'Tectonic not found. Install it (winget install tectonic) or put tectonic.exe on PATH.' }

$work = Join-Path $env:TEMP 'pdf_build'
Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $work, 'resumes\pdf' | Out-Null

foreach ($f in Get-ChildItem 'resumes\*.tex') {
    # Tectonic (XeTeX) has no \pdfglyphtounicode, so strip it in a temp copy only.
    $c = (Get-Content $f.FullName -Raw -Encoding UTF8) -replace '\\input\{glyphtounicode\}', '' -replace '\\pdfgentounicode=1', ''
    $p = Join-Path $work $f.Name
    [System.IO.File]::WriteAllText($p, $c, (New-Object System.Text.UTF8Encoding($false)))
    & $tectonic -X compile $p --outdir $work 2>&1 | Out-Null
    $pdf = Join-Path $work ($f.BaseName + '.pdf')
    if (Test-Path $pdf) { Copy-Item $pdf 'resumes\pdf\' -Force; "built $($f.BaseName).pdf" }
    else { Write-Warning "FAILED: $($f.Name)" }
}
