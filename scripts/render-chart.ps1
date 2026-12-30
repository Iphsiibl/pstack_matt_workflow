#requires -Version 5.1
# No Mermaid, browser or network needed for SVG. Pass -Chrome to refresh the PNG.
[CmdletBinding()]
param(
    [string]$OutDir,
    [switch]$Check,
    [string]$Chrome
)
$ErrorActionPreference = 'Stop'
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$labels = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'diagrams.json'), $utf8) | ConvertFrom-Json
$root = Split-Path -Parent $PSScriptRoot
$guide = [IO.File]::ReadAllText((Join-Path $root 'skill-router.md'), $utf8)
$readme = [IO.File]::ReadAllText((Join-Path $root 'README.md'), $utf8)
if (-not $OutDir) { $OutDir = Join-Path $root 'assets' }
$OutDir = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutDir)

function ConvertTo-Label([string]$Text) {
    return [Security.SecurityElement]::Escape($Text)
}

function Get-SourceMark([string]$Owner, [string]$Skill, [string]$Page) {
    $id = $Owner.ToLowerInvariant() + '-' + $Skill
    if ($Skill -cnotmatch '^[a-z0-9-]+$' -or -not $Page.Contains("(docs/catalog.md#$id)")) {
        throw "No matching guide link for $id"
    }
    switch -CaseSensitive ($Owner) {
        'Matt'   { '<circle class="Matt" r="5.5"/>' }
        'pstack' { '<path class="pstack" d="M0 -7L7 0 0 7 -7 0Z"/>' }
        default  { throw "Unknown source: $Owner" }
    }
}

function New-Chart([string]$Title, [string]$Description, [int]$Height, [string]$Drawing, [int]$Width = 840) {
    $titleText = ConvertTo-Label $Title
    $details = ConvertTo-Label $Description
    @"
<svg xmlns="http://www.w3.org/2000/svg" width="$Width" height="$Height" viewBox="0 0 $Width $Height" role="img" aria-labelledby="title desc">
  <title id="title">$titleText</title>
  <desc id="desc">$details</desc>
  <style>
    text{font-family:"Segoe UI","PingFang SC","Microsoft YaHei","Noto Sans CJK SC",sans-serif;fill:#172f41;font-size:18px}
    .paper{fill:#f3f6f8}.panel{fill:#fff;stroke:#d6e0e6}.sub{fill:#445f71;font-size:17px}
    .ink{fill:#17374a}.headline{fill:#fff;font-size:22px;font-weight:600}
    .path{stroke:#718b9a;fill:none;stroke-linecap:round;stroke-linejoin:round;stroke-width:1.8}
    .source{font-size:16px;font-weight:600}.label{font-weight:600;font-size:19px}
    .skill{font-family:Consolas,"Liberation Mono",monospace;font-size:18px;font-weight:700}
    .hero{font-size:26px}.num{font-size:16px;font-weight:700;fill:#a1efdb}
    .Matt{fill:#006e62}.pstack{fill:#9c460b}.dots{fill:#b8cbd6}
    @media (prefers-color-scheme:dark){
      text{fill:#eaf3f9}.paper{fill:#101922}.panel{fill:#1b2833;stroke:#364b5a}
      .ink{fill:#1d4055}.sub{fill:#bbcedb}.path{stroke:#91abbb}.dots{fill:#3f5667}
      .Matt{fill:#77e0c8}.pstack{fill:#ffb77d}
    }
  </style>
  <defs><pattern id="grid" width="14" height="14" patternUnits="userSpaceOnUse"><circle class="dots" cx="7" cy="7" r="1"/></pattern></defs>
  <rect class="paper" width="$Width" height="$Height" rx="16"/>
$Drawing
</svg>
"@
}

function New-DecisionChart([string]$Key, $Data, [switch]$Narrow) {
    if ($Data.choices.Count -ne 3 -or $Data.question.Count -ne 2) { throw "Expected a question and three choices in $Key" }
    $section = [regex]::Match($guide, "(?s)<a id=""$Key""></a>(.*?)(?=<a id=""b\d""|\z)").Groups[1].Value
    $q1 = ConvertTo-Label $Data.question[0]
    $q2 = ConvertTo-Label $Data.question[1]
    $desc = @()
    $rows = for ($i = 0; $i -lt 3; $i++) {
        $condition, $owner, $skill = $Data.choices[$i]
        if ($condition.Length -gt 8 -or $skill.Length -gt 30) { throw "Shorten the label in $Key row $i" }
        $desc += "$condition - $owner $skill"
        $condition = ConvertTo-Label $condition
        $mark = Get-SourceMark $owner $skill $section
        if ($Narrow) {
            $y = 96 + $i * 82
            @"
  <g transform="translate(0 $y)">
    <path class="path" d="M19 -8q0 8 9 8h9"/>
    <rect class="panel" x="37" y="-34" width="333" height="71" rx="10"/>
    <text class="label" x="51" y="-7">$condition</text>
    <g transform="translate(274 -13)">$mark</g>
    <text class="source $owner" x="287" y="-7">$owner</text>
    <text class="skill" x="51" y="21" style="font-size:17px">$skill</text>
  </g>
"@
            continue
        }
        $y = 42 + $i * 64
        @"
  <g transform="translate(0 $y)">
    <path class="path" d="M201 0h12m-5 -5 5 5-5 5"/>
    <text class="label" x="227" y="7">$condition</text>
    <rect class="panel" x="397" y="-25" width="428" height="50" rx="10"/>
    <g transform="translate(417 0)">$mark</g>
    <text class="source $owner" x="432" y="6">$owner</text>
    <text class="skill" x="498" y="6">$skill</text>
  </g>
"@
    }
    if ($Narrow) {
        $image = @"
  <path class="ink" d="M0 16Q0 0 16 0H364Q380 0 380 16V51H0Z"/>
  <text x="15" y="33" class="num">$($Key.ToUpperInvariant())</text>
  <text x="54" y="34" class="headline" style="font-size:20px">$q1$q2</text>
  <path class="path" d="M19 51V252"/>
$($rows -join [char]10)
"@
        return New-Chart ($Data.question -join '') ($desc -join ' / ') 308 $image 380
    }
    $image = @"
  <rect x="16" y="16" width="146" height="180" rx="12" class="ink"/>
  <rect x="115" y="22" width="41" height="38" fill="url(#grid)" opacity=".45"/>
  <text class="num" x="35" y="54">$($Key.ToUpperInvariant())</text>
  <path d="M35 72h24" stroke="#75d9c3" stroke-width="2"/>
  <text class="headline" x="35" y="117">$q1</text>
  <text class="headline" x="35" y="149">$q2</text>
  <path class="path" d="M162 106h39m0-64h-4q-11 0-11 11v106q0 11 11 11h4"/>
  <circle class="ink" cx="186" cy="106" r="4"/>
$($rows -join [char]10)
"@
    New-Chart ($Data.question -join '') ($desc -join ' / ') 212 $image
}

function New-HandoffChart($Data, [switch]$Narrow) {
    $desc = @()
    $steps = foreach ($side in 'from','to') {
        $entry, $owner, $skill, $action, $stop = $Data.$side
        $desc += "$entry - $owner $skill - $action - $stop"
        $mark = Get-SourceMark $owner $skill $readme
        if ($Narrow) {
            $y = if ($side -eq 'from') { 12 } else { 219 }
            @"
  <g transform="translate(12 $y)">
    <rect class="panel" width="356" height="153" rx="12"/>
    <path class="ink" d="M0 12Q0 0 12 0H344Q356 0 356 12V43H0Z"/>
    <text class="headline" x="18" y="29" style="font-size:20px">$(ConvertTo-Label $entry)</text>
    <g transform="translate(24 70)">$mark</g>
    <text class="source $owner" x="38" y="76">$owner</text>
    <text class="skill" x="110" y="77" style="font-size:22px">$skill</text>
    <text x="18" y="109">$(ConvertTo-Label $action)</text>
    <text class="sub" x="18" y="135">$(ConvertTo-Label $stop)</text>
  </g>
"@
            continue
        }
        $x = if ($side -eq 'from') { 20 } else { 510 }
        $icon = if ($side -eq 'from') {
            '<path d="M1 4h22v5a3 3 0 0 0 0 6v5H1v-5a3 3 0 0 0 0-6Zm14 3v2m0 3v1m0 3v1"/>'
        } else {
            '<circle cx="6" cy="5" r="3"/><circle cx="18" cy="8" r="3"/><circle cx="6" cy="19" r="3"/><path d="M6 8v8m12-5c0 8-8 1-12 6"/>'
        }
        @"
  <g transform="translate($x 0)">
    <rect class="panel" y="18" width="310" height="201" rx="13"/>
    <path class="ink" d="M0 31q0-13 13-13h284q13 0 13 13v43H0z"/>
    <g transform="translate(21 34)" fill="none" stroke="#9eead7" stroke-width="2" stroke-linejoin="round" stroke-linecap="round">$icon</g>
    <text class="headline" x="59" y="54">$(ConvertTo-Label $entry)</text>
    <g transform="translate(28 103)">$mark</g>
    <text x="44" y="109" class="source $owner">$owner</text>
    <text x="21" y="151" class="skill hero">$skill</text>
    <text x="22" y="191">$(ConvertTo-Label $action)</text>
    <path class="path" d="M28 220v24q0 7 7 7h10"/>
    <circle class="$owner" cx="46" cy="251" r="4"/>
    <text x="61" y="257" class="sub">$(ConvertTo-Label $stop)</text>
  </g>
"@
    }
    if ($Narrow) {
        $image = @"
  <path class="path" d="M37 166v47" stroke-dasharray="5 5"/>
  <path class="path" d="M31 207l6 7 6-7"/>
  <text class="sub" x="57" y="198">$(ConvertTo-Label $Data.condition) $(ConvertTo-Label $Data.transfer)</text>
$($steps -join [char]10)
"@
        return New-Chart $Data.title ($desc -join " / $($Data.condition) $($Data.transfer) / ") 384 $image 380
    }
    $image = @"
  <rect x="346" y="19" width="149" height="53" fill="url(#grid)"/>
  <rect x="346" y="211" width="149" height="53" fill="url(#grid)"/>
  <path class="path" d="M330 143H505" stroke-dasharray="6 6"/>
  <path class="path" d="M496 136l9 7-9 7"/>
  <text text-anchor="middle" class="label" x="420" y="122">$(ConvertTo-Label $Data.condition)</text>
  <text text-anchor="middle" class="sub" x="420" y="176">$(ConvertTo-Label $Data.transfer)</text>
$($steps -join [char]10)
"@
    New-Chart $Data.title ($desc -join " / $($Data.condition) $($Data.transfer) / ") 284 $image
}

$images = [ordered]@{}
foreach ($narrow in $false,$true) {
    $prefix = if ($narrow) { 'narrow/' } else { '' }
    $images[$prefix + '01-main.svg'] = New-HandoffChart $labels.handoff -Narrow:$narrow
    foreach ($i in 1..8) {
        $key = "b$i"
        $images[$prefix + "0$($i+1)-$key.svg"] = New-DecisionChart $key $labels.$key -Narrow:$narrow
    }
}
if (-not $Check) { [void][IO.Directory]::CreateDirectory((Join-Path $OutDir 'narrow')) }
foreach ($name in $images.Keys) {
    $svg = ($images[$name] -replace '\r\n', [string][char]10) + [char]10
    $null = [xml]$svg
    $dest = Join-Path $OutDir $name
    if ($Check) {
        if (-not [IO.File]::Exists($dest) -or [IO.File]::ReadAllText($dest, $utf8) -cne $svg) {
            throw "Outdated $name. Run scripts/render-chart.ps1 to refresh."
        }
    } else {
        [IO.File]::WriteAllText($dest, $svg, $utf8)
    }
}
Write-Output "OK: $($images.Count) SVG files in $OutDir"
if ($Chrome -and -not $Check) {
    $url = ([uri](Join-Path $OutDir '01-main.svg')).AbsoluteUri
    $png = Join-Path $OutDir '01-main.png'
    $profile = Join-Path ([IO.Path]::GetTempPath()) ('route-chart-' + [guid]::NewGuid())
    $options = @('--headless','--disable-gpu','--hide-scrollbars','--window-size=840,284',
        '--force-device-scale-factor=2', "--user-data-dir=""$profile""", "--screenshot=""$png""", $url)
    $process = Start-Process -FilePath $Chrome -ArgumentList $options -Wait -PassThru -WindowStyle Hidden
    if ($process.ExitCode -ne 0 -or -not (Test-Path -LiteralPath $png)) { throw 'PNG export failed.' }
    Write-Output "OK: $png"
}
