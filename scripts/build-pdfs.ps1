# Rebuilds resumes/pdf/*.pdf from resumes/*.tex using Tectonic (https://tectonic-typesetting.github.io).
# Usage (from repo root):  powershell -ExecutionPolicy Bypass -File scripts\build-pdfs.ps1
# If you have pdflatex/latexmk instead, compile resumes\*.tex there and copy the PDFs to resumes\pdf\.
$ErrorActionPreference = 'Stop'

$tectonic = (Get-Command tectonic -ErrorAction SilentlyContinue).Source
if (-not $tectonic) { $tectonic = Join-Path $env:TEMP 'tectonic\tectonic.exe' }
if (-not (Test-Path $tectonic)) { throw 'Tectonic not found. Install it (winget install tectonic) or put tectonic.exe on PATH.' }

$resumeDir = Join-Path (Split-Path -Parent $PSScriptRoot) 'resumes'
$pdfDir = Join-Path $resumeDir 'pdf'
$work = Join-Path $env:TEMP ('resume-pdfs-' + [guid]::NewGuid())
New-Item -ItemType Directory -Path $work | Out-Null

# Output PDF names (what you get when you download/save them).
$names = @{
    '01_fullstack_developer'         = 'Hazem Yasin - Full-Stack Developer'
    '02_backend_developer'           = 'Hazem Yasin - Backend Developer'
    '03_data_engineer'               = 'Hazem Yasin - Data Engineer'
    '04_it_support_customer_service' = 'Hazem Yasin - IT Support and Customer Service'
}
try {
    foreach ($base in ($names.Keys | Sort-Object)) {
        # Remove pdfTeX-only commands from the temporary XeTeX source.
        $c = [IO.File]::ReadAllText((Join-Path $resumeDir "$base.tex"))
        $c = $c.Replace('\input{glyphtounicode}', '').Replace('\pdfgentounicode=1', '')
        $p = Join-Path $work "$base.tex"
        [IO.File]::WriteAllText($p, $c, [Text.UTF8Encoding]::new($false))
        $log = Join-Path $work "$base.stderr"
        $process = Start-Process -FilePath $tectonic -ArgumentList @('-X', 'compile', "`"$p`"", '--outdir', "`"$work`"") -Wait -PassThru -NoNewWindow -RedirectStandardError $log
        if ($process.ExitCode -ne 0 -or -not (Test-Path -LiteralPath (Join-Path $work "$base.pdf"))) {
            Get-Content -LiteralPath $log | Write-Host
            throw "Failed to compile $base.tex; existing PDFs were not replaced."
        }
    }
    New-Item -ItemType Directory -Path $pdfDir -Force | Out-Null
    foreach ($base in ($names.Keys | Sort-Object)) {
        $outName = $names[$base] + '.pdf'
        Copy-Item -LiteralPath (Join-Path $work "$base.pdf") -Destination (Join-Path $pdfDir $outName) -Force
        "Built $outName"
    }
} finally {
    # Only remove the unique temp directory created by this invocation.
    Remove-Item -LiteralPath $work -Recurse -Force
}
