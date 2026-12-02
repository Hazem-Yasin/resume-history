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

# Output PDF names (what you get when you download/save them).
$names = @{
    '01_fullstack_developer'         = 'Hazem Yasin - Full-Stack Developer'
    '02_backend_developer'           = 'Hazem Yasin - Backend Developer'
    '03_data_engineer'               = 'Hazem Yasin - Data Engineer'
    '04_it_support_customer_service' = 'Hazem Yasin - IT Support and Customer Service'
}
Get-ChildItem 'resumes\pdf\*.pdf' -ErrorAction SilentlyContinue | Remove-Item -Force

foreach ($f in Get-ChildItem 'resumes\*.tex') {
    # Tectonic (XeTeX) has no \pdfglyphtounicode, so strip it in a temp copy only.
    $c = (Get-Content $f.FullName -Raw -Encoding UTF8) -replace '\\input\{glyphtounicode\}', '' -replace '\\pdfgentounicode=1', ''
    $p = Join-Path $work $f.Name
    [System.IO.File]::WriteAllText($p, $c, (New-Object System.Text.UTF8Encoding($false)))
    & cmd /c "`"$tectonic`" -X compile `"$p`" --outdir `"$work`" 2>&1" | Out-Null
    $pdf = Join-Path $work ($f.BaseName + '.pdf')
    $outName = if ($names.ContainsKey($f.BaseName)) { $names[$f.BaseName] } else { $f.BaseName }
    if (Test-Path $pdf) { Copy-Item $pdf (Join-Path 'resumes\pdf' ($outName + '.pdf')) -Force; "built $outName.pdf" }
    else { Write-Warning "FAILED: $($f.Name)" }
}
