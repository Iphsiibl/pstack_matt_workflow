# render-chart.ps1
# Renders every mermaid block of the routing chart to SVG, and the main chart to PNG.
#
#   powershell -ExecutionPolicy Bypass -File scripts\render-chart.ps1 [-OutDir assets]
#
# Needs @mermaid-js/mermaid-cli:
#   npm install -g @mermaid-js/mermaid-cli
# Pass -Mmdc <path> when mmdc is not on PATH. Pass -PuppeteerConfig <path> when the
# default Chrome download is unavailable. Pass -Chrome <path> to get the PNG as well.
#
# ASCII-only source (PS 5.1 parses a BOM-less .ps1 as ANSI).
param(
    [string]$Chart = '',
    [string]$OutDir = '',
    [bool]$Png = $true,
    [string]$Mmdc = '',
    [string]$PuppeteerConfig = '',
    [string]$Chrome = ''
)
$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)

$here = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
$repo = Split-Path -Parent $here
if (-not $Chart)  { $Chart = Join-Path $repo 'skill-router.md' }
if (-not $OutDir) { $OutDir = Join-Path $repo 'assets' }

# ---- locate mmdc ----------------------------------------------------------------------
if (-not $Mmdc) {
    $cmd = Get-Command mmdc.cmd -ErrorAction SilentlyContinue
    if ($cmd) { $Mmdc = $cmd.Source }
    else {
        $npmGlobal = (& npm root -g 2>$null)
        if ($npmGlobal) {
            $cand = Join-Path $npmGlobal '@mermaid-js\mermaid-cli\bin\mmdc.cmd'
            if (Test-Path $cand) { $Mmdc = $cand }
        }
    }
}
if (-not $Mmdc -or -not (Test-Path $Mmdc)) {
    Write-Output 'mmdc not found. Install it with: npm install -g @mermaid-js/mermaid-cli'
    Write-Output 'then re-run, or pass -Mmdc <path to mmdc.cmd>.'
    exit 1
}

if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }
Get-ChildItem $OutDir -Filter 'block*.mmd'  -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem $OutDir -Filter 'block*.svg'  -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem $OutDir -Filter 'block*.png'  -ErrorAction SilentlyContinue | Remove-Item -Force

$text = [System.IO.File]::ReadAllText($Chart)
$blocks = [regex]::Matches($text, '(?s)```mermaid[ \t]*\r?\n(.*?)\r?\n```')
Write-Output ("mermaid blocks found: {0}" -f $blocks.Count)

# block 1 is the main chart, blocks 2..9 are B1..B8
$names = @('01-main')
1..8 | ForEach-Object { $names += ("{0:00}-b{1}" -f ($_ + 1), $_) }

$pass = 0; $bad = 0
for ($i = 0; $i -lt $blocks.Count; $i++) {
    $n = $i + 1
    $mmd = Join-Path $OutDir ("block{0}.mmd" -f $n)
    $svg = Join-Path $OutDir ("block{0}.svg" -f $n)
    $out = Join-Path $OutDir ("{0}.svg" -f $names[$i])
    [System.IO.File]::WriteAllText($mmd, $blocks[$i].Groups[1].Value, $utf8)
    $args = @('-i', $mmd, '-o', $svg)
    if ($PuppeteerConfig -and (Test-Path $PuppeteerConfig)) { $args += @('-p', $PuppeteerConfig) }
    $log = & $Mmdc @args 2>&1 | Out-String
    if (Test-Path $svg) {
        Copy-Item $svg $out -Force
        $pass++
        Write-Output ("  PASS block{0}.svg -> {1} ({2} KB)" -f $n, (Split-Path -Leaf $out), [int]((Get-Item $out).Length / 1KB))
    } else {
        $bad++
        Write-Output ("  FAIL block{0}: {1}" -f $n, ($log -replace '\s+', ' '))
    }
}

if ($Png -and $pass -gt 0) {
    if (-not $Chrome) {
        $cand = Get-ChildItem -Path (Join-Path $env:LOCALAPPDATA 'ms-playwright'), (Join-Path $env:LOCALAPPDATA 'puppeteer') -Recurse -Filter 'chrome-headless-shell.exe' -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cand) { $Chrome = $cand.FullName }
    }
    if ($Chrome -and (Test-Path $Chrome)) {
        $pngPath = Join-Path $OutDir '01-main.png'
        $url = 'file:///' + ((Join-Path $OutDir '01-main.svg') -replace '\\', '/')
        $shotArg = '--screenshot=' + $pngPath
        $ErrorActionPreference = 'Continue'
        $chromeOut = (& $Chrome --headless --no-sandbox --disable-gpu --hide-scrollbars --virtual-time-budget=10000 --run-all-compositor-stages-before-draw --window-size=1700,1500 $shotArg $url 2>&1 | Out-String)
        $ErrorActionPreference = 'Stop'
        if (Test-Path $pngPath) { Write-Output ("  PNG  01-main.png ({0} KB)" -f [int]((Get-Item $pngPath).Length / 1KB)) }
        else { Write-Output ('  PNG  FAILED: ' + ($chromeOut -replace '\s+', ' ')) }
    } else {
        Write-Output '  PNG  skipped: no chrome-headless-shell found. Pass -Chrome <path>.'
    }
}
# clean up the per-block scratch files
Get-ChildItem $OutDir -Filter 'block*.mmd'  -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem $OutDir -Filter 'block*.svg'  -ErrorAction SilentlyContinue | Remove-Item -Force
Get-ChildItem $OutDir -Filter 'block*.png'  -ErrorAction SilentlyContinue | Remove-Item -Force

Write-Output ("render summary: pass={0} fail={1}" -f $pass, $bad)
if ($bad -gt 0) { exit 1 }
