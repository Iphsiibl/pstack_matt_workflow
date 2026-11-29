# verify-coverage.ps1
# Checks the routing chart: index table, node definitions, class lines, default routes,
# label prefixes, dangling refs, encoding, and the manual/auto skill split.
#
# ASCII-only source on purpose: PS 5.1 parses a BOM-less .ps1 as ANSI and mangles CJK.
# The CJK prefix is built from code points for the same reason.
#
#   powershell -ExecutionPolicy Bypass -File scripts\verify-coverage.ps1
#
# Optional arguments:
#   -Chart       path to the chart markdown (default: skill-router.md next to this script)
#   -SkillsRoot  path to the installed skill folders (default: %USERPROFILE%\.agents\skills)
param(
    [string]$Chart = '',
    [string]$SkillsRoot = ''
)

$ErrorActionPreference = 'Continue'
$script:fail = 0
function Chk($ok, $msg) {
    if ($ok) { Write-Host "  OK   $msg" } else { Write-Host "  FAIL $msg"; $script:fail++ }
}

# ---- locate the chart and the skill folders -------------------------------------------
$here = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
if (-not $Chart) {
    $c1 = Join-Path $here 'skill-router.md'
    $c2 = Join-Path (Split-Path -Parent $here) 'skill-router.md'
    if (Test-Path $c1) { $Chart = $c1 } elseif (Test-Path $c2) { $Chart = $c2 } else { $Chart = $c1 }
}
if (-not $SkillsRoot) { $SkillsRoot = Join-Path $env:USERPROFILE '.agents\skills' }
Write-Host "chart       : $Chart"
Write-Host "skills root : $SkillsRoot"

$text = [System.IO.File]::ReadAllText($Chart)

# CJK prefix built from code points so this script stays ASCII
$prefix = -join (@(0x4EC0,0x4E48,0x65F6,0x5019,0x624D,0x8D70,0x5B83,0xFF1A) | ForEach-Object { [char]$_ })
$lp = [string][char]0xFF08
$rp = [string][char]0xFF09

$haveInventory = Test-Path $SkillsRoot

if ($haveInventory) {
    Write-Host "== ground truth from SKILL.md frontmatter =="
    $manual = @{}; $auto = @{}
    foreach ($d in (Get-ChildItem $SkillsRoot -Directory)) {
        $f = Join-Path $d.FullName 'SKILL.md'
        if (-not (Test-Path $f)) { continue }
        $s = [System.IO.File]::ReadAllText($f)
        $m = [regex]::Match($s, '(?m)^name:\s*([A-Za-z0-9_.\-]+)\s*$')
        if (-not $m.Success) { continue }
        $n = $m.Groups[1].Value
        if ($s -match '(?m)^disable-model-invocation:\s*true\s*$') { $manual[$n] = $true } else { $auto[$n] = $true }
    }
    Write-Host "  manual=$($manual.Count) auto=$($auto.Count) total=$($manual.Count + $auto.Count)"
} else {
    Write-Host "== ground truth SKIPPED: no skill folders at $SkillsRoot =="
    Write-Host "   (the checks that need the local skill folders are skipped; the structural checks still run)"
}

Write-Host "== index table =="
$rowChart = @{}; $rowDesc = @{}; $rowHost = @{}
foreach ($line in ($text -split "`n")) {
    $m = [regex]::Match($line, '^\|\s*`([A-Za-z0-9_*.\-]+)`\s*\|\s*([^|]*)\|\s*([^|]*)\|\s*([^|]*)\|\s*([^|]*)\|')
    if ($m.Success) {
        $rowChart[$m.Groups[1].Value] = $m.Groups[3].Value.Trim()
        $rowDesc[$m.Groups[1].Value] = $m.Groups[4].Value.Trim()
        $rowHost[$m.Groups[1].Value] = $m.Groups[5].Value.Trim()
    }
}
$leafRows = @($rowChart.Keys | Where-Object { $rowChart[$_] -match '^B[1-8]$' })
$noteRows = @($rowChart.Keys | Where-Object { $rowChart[$_] -notmatch '^B[1-8]$' })
Chk ($leafRows.Count -eq 56) "leaf rows = $($leafRows.Count) (expect 56)"
Chk ($noteRows.Count -eq 1) "note rows = $($noteRows.Count) (expect 1)"
if ($haveInventory) {
    $missing = @()
    foreach ($n in $manual.Keys) {
        if ($n -like 'principle-*') { if (-not $rowChart.ContainsKey('principle-*')) { $missing += $n } }
        elseif (-not $rowChart.ContainsKey($n)) { $missing += $n }
    }
    Chk ($missing.Count -eq 0) "manual skills missing from index: $($missing.Count) $($missing -join ' ')"
    $extra = @($rowChart.Keys | Where-Object { $_ -ne 'principle-*' -and -not $manual.ContainsKey($_) })
    Chk ($extra.Count -eq 0) "index rows that are not manual skills: $($extra.Count) $($extra -join ' ')"
}

Write-Host "== agent-auto skills must not appear =="
if ($haveInventory) {
    $hits = @()
    foreach ($n in $auto.Keys) {
        $re = '(?<![A-Za-z0-9_\-])' + [regex]::Escape($n) + '(?![A-Za-z0-9_\-])'
        if ([regex]::IsMatch($text, $re, 'IgnoreCase')) { $hits += $n }
    }
    Chk ($hits.Count -eq 0) "agent-auto skill names present: $($hits.Count) $($hits -join ' ')"
} else {
    Write-Host "  SKIP (needs the skill folders)"
}

Write-Host "== mermaid blocks =="
$fence = ([string][char]96) * 3
$blocks = [regex]::Matches($text, "(?s)$fence" + 'mermaid\r?\n(.*?)' + $fence)
Chk ($blocks.Count -eq 9) "mermaid blocks = $($blocks.Count) (expect 9)"

# node shape:  ID["..."]  |  ID(["..."])  |  ID{"..."}   (definitions may sit inline after an edge)
$defRe = '(?m)(?:^|[ \t|>\|])([A-Za-z_][A-Za-z0-9_]*)[ \t]*(\(\[|\[|\{)'
$leafBlock = @{}; $leafLine2 = @{}; $leafLine3 = @{}; $classCount = @{}
$bi = 0
foreach ($b in $blocks) {
    $bi++
    $code = $b.Groups[1].Value
    $shape = @{}; $labels = @{}
    foreach ($dm in [regex]::Matches($code, $defRe)) {
        $id = $dm.Groups[1].Value
        if (-not $shape.ContainsKey($id)) { $shape[$id] = $dm.Groups[2].Value }
    }
    foreach ($lm in [regex]::Matches($code, '(?m)(?:^|[ \t|>\|])(L_[A-Za-z0-9_]*)[ \t]*\["([^"]*)"\]')) {
        $id = $lm.Groups[1].Value
        if (-not $leafBlock.ContainsKey($id)) { $leafBlock[$id] = $bi }
        $lines = $lm.Groups[2].Value -split '<br/>'
        if ($lines.Count -ge 2) { $leafLine2[$id] = $lines[1] }
        if ($lines.Count -ge 3) { $leafLine3[$id] = $lines[2] }
    }
    if ($bi -eq 1) {
        Chk ($shape.Count -le 20) "main chart node count = $($shape.Count)"
    } else {
        Chk ($shape.Count -le 15) "block $bi node count = $($shape.Count) (limit 15)"
        $entry = 'B' + ($bi - 1)
        Chk ($shape.ContainsKey($entry)) "block $bi has entry node $entry"
    }
    $edges = [regex]::Matches($code, '(?m)(?<src>[A-Za-z_][A-Za-z0-9_]*)[ \t]*(?<arrow>==>|-->)[ \t]*(?:\|(?<lbl>[^|\r\n]*)\|[ \t]*)?(?<tgt>[A-Za-z_][A-Za-z0-9_]*)')
    $dangling = @(); $thin = @(); $judge = @{}
    foreach ($e in $edges) {
        $sId = $e.Groups['src'].Value; $tId = $e.Groups['tgt'].Value
        $ar = $e.Groups['arrow'].Value; $lb = $e.Groups['lbl'].Value
        if (-not $shape.ContainsKey($tId)) { $dangling += "${bi}:$tId" }
        if (-not $shape.ContainsKey($sId)) { $dangling += "${bi}:$sId" }
        if ($ar -eq '-->') { if (-not $lb.StartsWith($prefix)) { $thin += "${bi}:$sId->$tId" } }
        if ($shape.ContainsKey($sId) -and $shape[$sId] -eq '{') { $judge[$sId] = @(@($judge[$sId]) + @($ar)) }
    }
    Chk ($dangling.Count -eq 0) "block $bi dangling refs: $($dangling -join ' ')"
    Chk ($thin.Count -eq 0) "block $bi thin edges missing prefix: $($thin -join ' ')"
    $bad = @()
    foreach ($j in $judge.Keys) {
        $n = @($judge[$j] | Where-Object { $_ -eq '==>' }).Count
        if ($n -ne 1) { $bad += "${j}($n)" }
    }
    Chk ($bad.Count -eq 0) "block $bi decision nodes without exactly one ==> : $($bad -join ' ')"
    foreach ($cm in [regex]::Matches($code, '(?m)^\s*class\s+([A-Za-z0-9_,]+)\s+(matt|pstack|self|principle)\s*$')) {
        foreach ($id in ($cm.Groups[1].Value -split ',')) {
            $id = $id.Trim()
            if ($id -like 'L_*') { $classCount[$id] = [int]$classCount[$id] + 1 }
        }
    }
}
Chk ($leafBlock.Count -eq 56) "leaf node definitions = $($leafBlock.Count) (expect 56)"
$badClass = @()
foreach ($id in $leafBlock.Keys) { if ([int]$classCount[$id] -ne 1) { $badClass += "${id}=$($classCount[$id])" } }
Chk ($badClass.Count -eq 0) "leaves without exactly one class line: $($badClass -join ' ')"

Write-Host "== index rows vs nodes =="
$badMap = @(); $badDesc = @(); $badHost = @()
foreach ($n in $leafRows) {
    $id = if ($n -eq 'principle-*') { 'L_principle_group' } else { 'L_' + ($n -replace '[^A-Za-z0-9]', '_') }
    if (-not $leafBlock.ContainsKey($id)) { $badMap += "${n}->$id missing"; continue }
    $expectBlock = [int]$rowChart[$n].Substring(1) + 1
    if ([int]$leafBlock[$id] -ne $expectBlock) { $badMap += "${n}->$id in block $($leafBlock[$id]) expected $expectBlock" }
    $d = $rowDesc[$n]
    if ($leafLine2.ContainsKey($id) -and $d -ne $leafLine2[$id]) { $badDesc += "${n} : idx[$d] node[$($leafLine2[$id])]" }
    # node line 3 is "<source>[ · <host requirement>]; index column 5 holds the requirement
    # line 3 is "<source>[ · <requirement>[ · <status>]]"; compare everything after the first dot
    $nodeReq = ''
    if ($leafLine3.ContainsKey($id)) {
        $sep = ' ' + [string][char]0x00B7 + ' '
        $p = $leafLine3[$id].IndexOf($sep)
        if ($p -ge 0) { $nodeReq = $leafLine3[$id].Substring($p + $sep.Length).Trim() }
    }
    $idxReq = $rowHost[$n]
    if ($idxReq -eq '无') { $idxReq = '' }
    if ($nodeReq -ne $idxReq) { $badHost += "${n} : idx[$idxReq] node[$nodeReq]" }
}
Chk ($badMap.Count -eq 0) "index rows without a matching leaf node: $($badMap -join ' | ')"
Chk ($badDesc.Count -eq 0) "index description != node line 2: $($badDesc -join ' | ')"
Chk ($badHost.Count -eq 0) "index host requirement != node line 3: $($badHost -join ' | ')"

Write-Host "== body counts vs local inventory =="
if ($haveInventory) {
    # the manual-skill count quoted in the body must match what is installed here
    $manualCount = $manual.Count
    $quoted = [regex]::Match($text, '对应两个来源里 (\d+) 个只能手动调用的 skill')
    if ($quoted.Success) {
        Chk ([int]$quoted.Groups[1].Value -eq $manualCount) "body manual-skill count = $($quoted.Groups[1].Value) vs local $manualCount"
    } else {
        Chk $false "body manual-skill count not found (expected '...N 个只能手动调用的 skill')"
    }
    # the auto-invoked count must NOT be hardcoded: it depends on the local install
    $hardAuto = [regex]::Match($text, 'agent 自己会调的 (\d+) 个')
    Chk (-not $hardAuto.Success) "no hardcoded auto-skill count in body (found '$($hardAuto.Value)')"
} else {
    Write-Host "  SKIP (needs the skill folders)"
}


Write-Host "== README main chart =="
$readmePath = Join-Path (Split-Path -Parent $here) 'README.md'
if (Test-Path $readmePath) {
    $rtext = [System.IO.File]::ReadAllText($readmePath)
    $rBlocks = [regex]::Matches($rtext, "(?s)" + $fence + 'mermaid\r?\n(.*?)\r?\n' + $fence)
    Chk ($rBlocks.Count -eq $blocks.Count) "README mermaid block count = $($rBlocks.Count) vs chart $($blocks.Count)"
    $drift = @()
    for ($i = 0; $i -lt [Math]::Min($rBlocks.Count, $blocks.Count); $i++) {
        if ($rBlocks[$i].Groups[1].Value.TrimEnd() -ne $blocks[$i].Groups[1].Value.TrimEnd()) { $drift += ("block " + ($i + 1)) }
    }
    Chk ($drift.Count -eq 0) "README charts match skill-router.md block for block: $($drift -join ', ')"
} else {
    Chk $false "README.md not found next to the chart"
}Write-Host "== embedded script copy =="
$fence = ([string][char]96) * 3
$openTag = $fence + 'powershell' + "`n"
$oi = $text.IndexOf($openTag)
if ($oi -lt 0) {
    Chk $false "embedded copy of verify-coverage.ps1 not found"
} else {
    $oc = $text.IndexOf($fence, $oi + $openTag.Length)
    $body = $text.Substring($oi + $openTag.Length, $oc - $oi - $openTag.Length)
    $self = [System.IO.File]::ReadAllText($PSCommandPath)
    $same = ($body.TrimEnd() -eq $self.TrimEnd())
    Chk $same "embedded copy matches scripts\verify-coverage.ps1"
}

Write-Host "== encoding =="
$bytes = [System.IO.File]::ReadAllBytes($Chart)
Chk (-not ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)) "file has no UTF-8 BOM"
Chk (-not ($text.Contains("`r`n"))) "file uses LF line endings"

Write-Host ""
if ($script:fail -eq 0) { Write-Host "RESULT: all checks passed" } else { Write-Host "RESULT: $script:fail check(s) FAILED" }
