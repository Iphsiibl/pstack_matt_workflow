#requires -Version 5.1
# Offline checks for the routing guide. No installed skills or network required.
# Optional: compare source trees at the revisions in docs/sources.json.
#   .\scripts\verify-coverage.ps1 -MattRoot ..\skills\skills -PstackRoot ..\plugins\pstack\skills
# Keep this file ASCII for Windows PowerShell 5.1. The guides are UTF-8.

[CmdletBinding()]
param(
    [string]$MattRoot,
    [string]$PstackRoot
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$utf8 = [System.Text.UTF8Encoding]::new($false, $true)
$problems = [System.Collections.Generic.List[string]]::new()

function Test-GuideRule([bool]$Valid, [string]$Message) {
    if (-not $Valid) { $problems.Add($Message) }
}

# Only the two top-level scalar fields used by the pinned SKILL.md files matter.
# A YAML example in the body must never turn an automatic skill into a manual one.
function Compare-SourceSkills([string]$Owner, [string]$Root, [string[]]$Expected) {
    $folder = (Get-Item -LiteralPath $Root).FullName.TrimEnd([char[]]'\/')
    $actual = @()
    foreach ($file in Get-ChildItem -LiteralPath $folder -Recurse -File -Filter SKILL.md) {
        $raw = [IO.File]::ReadAllText($file.FullName, $utf8)
        if ($raw -notmatch '(?ms)\A---[ \t]*\r?\n(.*?)^---[ \t]*\r?$') {
            throw "Missing frontmatter in $($file.FullName)"
        }
        $header = $Matches[1]
        if ($header -notmatch '(?m)^disable-model-invocation:[ \t]*true[ \t]*(?:#.*)?\r?$') { continue }
        if ($header -notmatch '(?m)^name:[ \t]*["'']?([a-z0-9_.-]+)["'']?[ \t]*(?:#.*)?\r?$') {
            throw "Missing or unsupported name in $($file.FullName)"
        }
        $name = $Matches[1]
        $dir = $file.DirectoryName.Substring($folder.Length + 1).Replace('\', '/')
        Test-GuideRule ($name -ceq $file.Directory.Name) "$Owner/$dir declares a different name: $name"
        $actual += $dir
    }
    foreach ($diff in Compare-Object -ReferenceObject $Expected -DifferenceObject $actual -CaseSensitive) {
        $what = if ($diff.SideIndicator -eq '=>') { 'not in snapshot' } else { 'not manual or missing from source' }
        $problems.Add("$Owner/$($diff.InputObject): $what")
    }
    Write-Host "Source check: $Owner, $($actual.Count) manual skills in $folder"
}

# The four guides use explicit anchors. Resolve links relative to their own file.
$readme = 'README.md'
$guide = 'skill-router.md'
$flows = 'docs/workflows.md'
$catalog = 'docs/catalog.md'
$pages = @{}
$sections = @{}
$links = @{}
foreach ($page in $readme, $guide, $flows, $catalog) {
    $text = [IO.File]::ReadAllText((Join-Path $repo $page), $utf8)
    $pages[$page] = $text -replace '(?ms)^\x60{3}[^\r\n]*\r?\n.*?^\x60{3}[ \t]*\r?$', ''
    $links[$page] = [Collections.Generic.HashSet[string]]::new()
    $sections[$page] = [hashtable]::new([StringComparer]::Ordinal)
    $pattern = '(?s)<a\s+id="([^"]+)"\s*></a>(.*?)(?=<a\s+id="|\z)'
    foreach ($tag in [regex]::Matches($pages[$page], $pattern)) {
        $id = $tag.Groups[1].Value
        Test-GuideRule (-not $sections[$page].ContainsKey($id)) "Duplicate anchor: $page#$id"
        $sections[$page][$id] = $tag.Groups[2].Value
    }
}

$prefix = $repo + [IO.Path]::DirectorySeparatorChar
foreach ($page in $pages.Keys) {
    $file = Join-Path $repo $page
    $pattern = '\[[^\]\r\n]*\]\(\s*<?([^\s>)]+)>?\s*\)|<(?:img|source|a)\b[^>]*?\s(?:src|srcset|href)="([^"]+)"'
    foreach ($match in [regex]::Matches($pages[$page], $pattern)) {
        $url = $match.Groups[1].Value + $match.Groups[2].Value
        if ($url -match '^(https?:|mailto:)') { continue }
        $parts = [Uri]::UnescapeDataString($url) -split '#', 2
        $path = $file
        if ($parts[0]) {
            $path = [IO.Path]::GetFullPath([IO.Path]::Combine([IO.Path]::GetDirectoryName($file), $parts[0]))
        }
        if (-not $path.StartsWith($prefix) -or -not (Test-Path -LiteralPath $path)) {
            $problems.Add("$page -> missing or external path: $url")
            continue
        }
        $key = $path.Substring($prefix.Length).Replace('\', '/')
        if ($parts.Count -eq 2) {
            $found = $sections.ContainsKey($key) -and $sections[$key].ContainsKey($parts[1])
            Test-GuideRule $found "$page -> missing anchor: $url"
            $key += '#' + $parts[1]
        }
        [void]$links[$page].Add($key)
    }
}

foreach ($i in 1..8) {
    Test-GuideRule ($links[$readme].Contains("$guide#b$i")) "Home page does not link to branch b$i"
}
foreach ($route in 'plan', 'build', 'design', 'handoff', 'retro') {
    $target = "$flows#$route"
    Test-GuideRule ($links[$readme].Contains($target) -or $links[$guide].Contains($target)) "Unreachable: $target"
    foreach ($author in 'matt', 'pstack') {
        $present = $sections[$flows][$route] -cmatch "\]\((?:\./)?catalog\.md#$author-"
        Test-GuideRule $present "$target has no skill link from $author"
    }
}

# Each ID has one detail entry. The principle collection has one shared anchor
# with individual links to the pinned sources underneath it.
$entries = $sections[$catalog]
$inventory = [IO.File]::ReadAllText((Join-Path $repo 'docs/sources.json'), $utf8) | ConvertFrom-Json
$roots = @{ Matt = $MattRoot; pstack = $PstackRoot }
$expected = @{}
$seen = @{}
foreach ($owner in 'Matt', 'pstack') {
    $src = $inventory.$owner
    if ($src.commit -cnotmatch '^[a-f0-9]{40}$' -or -not $src.manual) {
        throw "Incomplete source snapshot: $owner"
    }
    $base = "https://github.com/$($src.repository)/blob/$($src.commit)/$($src.skillsRoot)"
    foreach ($dir in $src.manual) {
        $name = ($dir -split '/')[-1]
        $key = "$owner/$name"
        Test-GuideRule (-not $seen.ContainsKey($key)) "Duplicate in snapshot: $key"
        $seen[$key] = $true
        $id = $owner.ToLowerInvariant() + '-' + $name
        if ($id -like 'pstack-principle-*') { $id = 'pstack-principles' }
        $expected[$id] = $true
        if ($entries.ContainsKey($id)) {
            $url = "$base/$dir/SKILL.md"
            Test-GuideRule ($entries[$id].Contains("]($url)")) "Missing pinned link at #$($id): $url"
        }
    }
    if ($roots[$owner]) { Compare-SourceSkills $owner $roots[$owner] $src.manual }
}
foreach ($id in $entries.Keys -match '^(matt|pstack)-') {
    Test-GuideRule ($expected.ContainsKey($id)) "Unknown catalog entry: $id"
}
foreach ($id in $expected.Keys) {
    Test-GuideRule ($entries.ContainsKey($id)) "Missing catalog entry: $id"
    Test-GuideRule ($links[$guide].Contains("$catalog#$id")) "Unreachable from $guide : $id"
}

if ($problems.Count) {
    foreach ($problem in $problems) { Write-Host "FAIL  $problem" }
    Write-Host "FAILED: $($problems.Count) problem(s)."
    exit 1
}
Write-Host "OK: $($seen.Count) manual skills, $($expected.Count) catalog entries, $($pages.Count) guides."
Write-Host 'OK: pinned links, local paths, anchors, branches and cross-source workflows.'
