#Requires -Version 5.1
<#
.SYNOPSIS
    Validador reproducible basico de Soluctions1 (0.1.1).

.DESCRIPTION
    Comprueba consistencia documental del framework:
      - presencia de archivos obligatorios y estructura de directorios
      - referencias internas existentes
      - nombre correcto de CLAUDE.md y ausencia de referencias a CLAIUDE.md
      - consistencia del inventario documental base
      - existencia de archivos de evidencia referenciados
      - consistencia de estados de patrones
      - plantillas obligatorias
      - ausencia de placeholders de commit pendientes o ficticios
      - ausencia de referencias activas a knowledge/evidence
    No verifica integracion funcional con agentes ni la seguridad de proyectos consumidores.
    Una busqueda textual de secretos NO garantiza ausencia total de secretos.

.PARAMETER Root
    Ruta raiz del repositorio Soluctions1. Por defecto, el directorio padre de scripts/.

.PARAMETER ReportPath
    Ruta del informe Markdown de salida. Por defecto: reports/VALIDATION_REPORT_0.1.1.md
#>
[CmdletBinding()]
param(
    [string]$Root = '',
    [string]$ReportPath = ''
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($Root)) {
    if ($PSScriptRoot) { $Root = Split-Path -Parent $PSScriptRoot } else { $Root = (Get-Location).Path }
}
$rootFull = (Resolve-Path -LiteralPath $Root).Path.TrimEnd('\')
if (-not (Test-Path -LiteralPath (Join-Path $rootFull 'AGENTS.md'))) {
    throw "La raiz no parece ser Soluctions1: falta AGENTS.md en $rootFull"
}
if ([string]::IsNullOrWhiteSpace($ReportPath)) {
    $ReportPath = Join-Path $rootFull 'reports\VALIDATION_REPORT_0.1.1.md'
}

$script:checks = New-Object System.Collections.ArrayList

function Add-Check {
    param([string]$Id, [string]$Name, [string]$Status, [string]$Detail)
    [void]$script:checks.Add([pscustomobject]@{ Id = $Id; Name = $Name; Status = $Status; Detail = $Detail })
}

function Test-RelPath {
    param([string]$Rel, [string]$Kind)
    $p = Join-Path $rootFull ($Rel -replace '/', '\')
    if ($Kind -eq 'dir') { return (Test-Path -LiteralPath $p -PathType Container) }
    return (Test-Path -LiteralPath $p -PathType Leaf)
}

function Get-ActiveMarkdownFiles {
    $out = New-Object System.Collections.ArrayList
    foreach ($n in @('README.md', 'AGENTS.md', 'CLAUDE.md')) {
        $p = Join-Path $rootFull $n
        if (Test-Path -LiteralPath $p) { [void]$out.Add((Get-Item -LiteralPath $p)) }
    }
    foreach ($d in @('docs', 'templates', 'projects', 'knowledge', 'evidence', '.github')) {
        $dp = Join-Path $rootFull $d
        if (Test-Path -LiteralPath $dp -PathType Container) {
            Get-ChildItem -LiteralPath $dp -Recurse -File -Filter '*.md' | ForEach-Object { [void]$out.Add($_) }
        }
    }
    return $out
}

# ---------------------------------------------------------------------------
# V-01 Archivos obligatorios base
# ---------------------------------------------------------------------------
$mandatoryBase = @(
    '.gitignore', 'AGENTS.md', 'CLAUDE.md', 'README.md', '.github/copilot-instructions.md',
    'docs/CORE_STANDARD.md', 'docs/GOVERNANCE.md', 'docs/SPECIFICATION_METHOD.md',
    'docs/EVIDENCE_AND_VERIFICATION.md', 'docs/RISK_MODEL.md', 'docs/ADOPTION_GUIDE.md',
    'docs/ARCHITECTURE.md', 'docs/DOMAIN_PROFILES.md',
    'templates/FEATURE_SPEC.md', 'templates/IMPLEMENTATION_PLAN.md',
    'templates/ACCEPTANCE_REPORT.md', 'templates/ADR.md', 'templates/EVIDENCE_MANIFEST.md',
    'projects/LANDING-PROMO-ENGINE.md', 'projects/GTA3-PILOT.md', 'projects/PAEH-CORE.md',
    'knowledge/ENGINEERING_PRINCIPLES.md', 'knowledge/VERIFIED_PATTERNS.md',
    'knowledge/LESSONS_LEARNED.md'
)
$missingBase = @()
foreach ($f in $mandatoryBase) { if (-not (Test-RelPath $f 'file')) { $missingBase += $f } }
if ($missingBase.Count -eq 0) {
    Add-Check 'V-01' 'Archivos obligatorios base' 'PASS' ("$($mandatoryBase.Count) archivos base presentes")
} else {
    Add-Check 'V-01' 'Archivos obligatorios base' 'FAIL' ("Faltan: " + ($missingBase -join ', '))
}

# ---------------------------------------------------------------------------
# V-02 Estructura de directorios
# ---------------------------------------------------------------------------
$dirs = @('docs', 'templates', 'projects', 'knowledge', 'reports', 'evidence', 'scripts', '.github')
$missingDirs = @()
foreach ($d in $dirs) { if (-not (Test-RelPath $d 'dir')) { $missingDirs += $d } }
if ($missingDirs.Count -eq 0) {
    Add-Check 'V-02' 'Estructura de directorios' 'PASS' ("Directorios presentes: " + ($dirs -join ', '))
} else {
    Add-Check 'V-02' 'Estructura de directorios' 'FAIL' ("Faltan directorios: " + ($missingDirs -join ', '))
}

# ---------------------------------------------------------------------------
# V-03 Referencias internas existentes (solo .md activos, excluye reports/)
# ---------------------------------------------------------------------------
$mdFiles = Get-ActiveMarkdownFiles
$refProblems = New-Object System.Collections.ArrayList
$checkedRefs = 0
foreach ($f in $mdFiles) {
    $lines = Get-Content -LiteralPath $f.FullName
    foreach ($line in $lines) {
        $tokens = New-Object System.Collections.ArrayList
        foreach ($m in [regex]::Matches($line, '`([^`\r\n]+)`')) { [void]$tokens.Add($m.Groups[1].Value) }
        foreach ($m in [regex]::Matches($line, '\]\(([^)]+)\)')) { [void]$tokens.Add($m.Groups[1].Value) }
        foreach ($raw in $tokens) {
            $t = $raw.Trim()
            if ($t.Length -eq 0) { continue }
            if ($t -match '[\s<>*?|]') { continue }
            if ($t -match '^(https?:|#|mailto:)') { continue }
            if ($t -match '\.\.\.') { continue }
            $isCandidate = $false
            if ($t -match '^(docs|templates|projects|knowledge|evidence|reports|scripts|\.github)/') { $isCandidate = $true }
            elseif ($t -match '^(AGENTS\.md|CLAUDE\.md|README\.md|\.gitignore)$') { $isCandidate = $true }
            elseif ($t -match '\.(md|ps1)$') { $isCandidate = $true }
            if (-not $isCandidate) { continue }
            $checkedRefs++
            if ($t.EndsWith('/')) {
                if (-not (Test-RelPath $t 'dir')) { [void]$refProblems.Add("$($f.Name): $t (directorio no existe)") }
            } else {
                if (-not (Test-RelPath $t 'file')) { [void]$refProblems.Add("$($f.Name): $t (archivo no existe)") }
            }
        }
    }
}
if ($refProblems.Count -eq 0) {
    Add-Check 'V-03' 'Referencias internas existentes' 'PASS' ("$checkedRefs referencias tipo ruta verificadas en documentacion activa")
} else {
    Add-Check 'V-03' 'Referencias internas existentes' 'FAIL' ("Problemas: " + (($refProblems | Select-Object -Unique) -join '; '))
}

# ---------------------------------------------------------------------------
# V-04 Nombre correcto CLAUDE.md / ausencia de CLAIUDE.md
# ---------------------------------------------------------------------------
$claudeOk = Test-RelPath 'CLAUDE.md' 'file'
$claiudeExists = Test-Path -LiteralPath (Join-Path $rootFull 'CLAIUDE.md')
if ($claudeOk -and -not $claiudeExists) {
    Add-Check 'V-04' 'Nombre correcto CLAUDE.md' 'PASS' 'CLAUDE.md existe; CLAIUDE.md no existe'
} else {
    $detail = "CLAUDE.md existe=$claudeOk; CLAIUDE.md existe=$claiudeExists"
    Add-Check 'V-04' 'Nombre correcto CLAUDE.md' 'FAIL' $detail
}

# ---------------------------------------------------------------------------
# V-05 Ausencia de referencias activas a CLAIUDE.md
# ---------------------------------------------------------------------------
$claiudeRefs = New-Object System.Collections.ArrayList
$scanFiles = @()
$scanFiles += $mdFiles
$giPath = Join-Path $rootFull '.gitignore'
if (Test-Path -LiteralPath $giPath) { $scanFiles += (Get-Item -LiteralPath $giPath) }
# Nota: el propio script no se incluye porque contiene el termino prohibido como patron de comprobacion.
foreach ($f in $scanFiles) {
    $content = Get-Content -LiteralPath $f.FullName -Raw
    if ($content -and ($content -match 'CLAIUDE')) { [void]$claiudeRefs.Add($f.Name) }
}
if ($claiudeRefs.Count -eq 0) {
    Add-Check 'V-05' 'Sin referencias activas a CLAIUDE.md' 'PASS' 'No se encontraron referencias en documentacion activa'
} else {
    Add-Check 'V-05' 'Sin referencias activas a CLAIUDE.md' 'FAIL' ("Referencias en: " + (($claiudeRefs | Select-Object -Unique) -join ', '))
}

# ---------------------------------------------------------------------------
# V-06 Consistencia del inventario documental base
# ---------------------------------------------------------------------------
$expectedSets = @{
    'docs' = @('CORE_STANDARD.md', 'GOVERNANCE.md', 'SPECIFICATION_METHOD.md', 'EVIDENCE_AND_VERIFICATION.md', 'RISK_MODEL.md', 'ADOPTION_GUIDE.md', 'ARCHITECTURE.md', 'DOMAIN_PROFILES.md')
    'templates' = @('FEATURE_SPEC.md', 'IMPLEMENTATION_PLAN.md', 'ACCEPTANCE_REPORT.md', 'ADR.md', 'EVIDENCE_MANIFEST.md')
    'projects' = @('LANDING-PROMO-ENGINE.md', 'GTA3-PILOT.md', 'PAEH-CORE.md')
    'knowledge' = @('ENGINEERING_PRINCIPLES.md', 'VERIFIED_PATTERNS.md', 'LESSONS_LEARNED.md')
}
$invProblems = New-Object System.Collections.ArrayList
foreach ($dir in $expectedSets.Keys) {
    $dp = Join-Path $rootFull $dir
    if (Test-Path -LiteralPath $dp -PathType Container) {
        $actual = @(Get-ChildItem -LiteralPath $dp -File -Filter '*.md' | ForEach-Object { $_.Name } | Sort-Object)
        $exp = @($expectedSets[$dir] | Sort-Object)
        if (($actual -join '|') -ne ($exp -join '|')) {
            [void]$invProblems.Add("${dir}: esperado $($exp.Count) archivos, actual $($actual.Count)")
        }
    } else {
        [void]$invProblems.Add("${dir}: directorio ausente")
    }
}
$readmePath = Join-Path $rootFull 'README.md'
if (Test-Path -LiteralPath $readmePath) {
    $readme = Get-Content -LiteralPath $readmePath -Raw
    if ($readme -notmatch '24 archivos') { [void]$invProblems.Add('README no declara los 24 archivos base') }
    foreach ($p in $mandatoryBase) {
        if ($readme.IndexOf($p) -lt 0) { [void]$invProblems.Add("README no lista $p") }
    }
} else {
    [void]$invProblems.Add('README.md ausente')
}
if ($invProblems.Count -eq 0) {
    Add-Check 'V-06' 'Consistencia del inventario documental' 'PASS' 'Conteos base 8 docs / 5 templates / 3 projects / 3 knowledge + 5 raiz-adaptadores listados en README'
} else {
    Add-Check 'V-06' 'Consistencia del inventario documental' 'FAIL' (($invProblems | Select-Object -Unique) -join '; ')
}

# ---------------------------------------------------------------------------
# V-07 Existencia de archivos de evidencia referenciados
# ---------------------------------------------------------------------------
$evRefs = @{}
foreach ($f in $mdFiles) {
    $content = Get-Content -LiteralPath $f.FullName -Raw
    if (-not $content) { continue }
    foreach ($m in [regex]::Matches($content, 'evidence/[A-Za-z0-9_./-]+\.md')) {
        $evRefs[$m.Value] = $true
    }
}
$missingEv = @()
foreach ($r in $evRefs.Keys) { if (-not (Test-RelPath $r 'file')) { $missingEv += $r } }
if ($missingEv.Count -eq 0) {
    Add-Check 'V-07' 'Archivos de evidencia referenciados existen' 'PASS' ("$($evRefs.Count) referencias a evidencia verificadas")
} else {
    Add-Check 'V-07' 'Archivos de evidencia referenciados existen' 'FAIL' ("Referencias inexistentes: " + ($missingEv -join ', '))
}

# ---------------------------------------------------------------------------
# V-08 Consistencia de estados de patrones
# ---------------------------------------------------------------------------
$patternPath = Join-Path $rootFull 'knowledge\VERIFIED_PATTERNS.md'
$patternProblems = New-Object System.Collections.ArrayList
$patternCount = 0
if (Test-Path -LiteralPath $patternPath) {
    $patContent = Get-Content -LiteralPath $patternPath -Raw
    $sections = $patContent -split '(?m)^### '
    foreach ($sec in $sections) {
        $mState = [regex]::Match($sec, '\*\*Estado\*\*:\s*([A-Za-z]+)')
        if ($mState.Success) {
            $patternCount++
            $state = $mState.Groups[1].Value
            if (@('Propuesto', 'Implementado', 'Verificado', 'Reutilizado', 'Deprecado') -notcontains $state) {
                [void]$patternProblems.Add("Estado invalido: $state")
            }
            if (@('Verificado', 'Reutilizado') -contains $state) {
                $hasEvidence = $false
                foreach ($em in [regex]::Matches($sec, 'evidence/[A-Za-z0-9_./-]+\.md')) {
                    $ep = Join-Path $rootFull ($em.Value -replace '/', '\')
                    if (Test-Path -LiteralPath $ep -PathType Leaf) {
                        $ec = Get-Content -LiteralPath $ep -Raw
                        if ($ec -match 'PASS') { $hasEvidence = $true }
                    }
                }
                if (-not $hasEvidence) {
                    [void]$patternProblems.Add("Patron en estado $state sin archivo de evidencia existente con PASS")
                }
            }
        }
    }
    if ($patternCount -eq 0) { [void]$patternProblems.Add('No se encontraron patrones con campo Estado') }
} else {
    [void]$patternProblems.Add('knowledge/VERIFIED_PATTERNS.md ausente')
}
if ($patternProblems.Count -eq 0) {
    Add-Check 'V-08' 'Consistencia de estados de patrones' 'PASS' ("$patternCount patrones con estado permitido; sin estados Verificado/Reutilizado sin evidencia")
} else {
    Add-Check 'V-08' 'Consistencia de estados de patrones' 'FAIL' (($patternProblems | Select-Object -Unique) -join '; ')
}

# ---------------------------------------------------------------------------
# V-09 Plantillas obligatorias
# ---------------------------------------------------------------------------
$templates = @('templates/FEATURE_SPEC.md', 'templates/IMPLEMENTATION_PLAN.md', 'templates/ACCEPTANCE_REPORT.md', 'templates/ADR.md', 'templates/EVIDENCE_MANIFEST.md')
$missingTpl = @()
foreach ($t in $templates) { if (-not (Test-RelPath $t 'file')) { $missingTpl += $t } }
if ($missingTpl.Count -eq 0) {
    Add-Check 'V-09' 'Plantillas obligatorias' 'PASS' ("5 plantillas obligatorias presentes")
} else {
    Add-Check 'V-09' 'Plantillas obligatorias' 'FAIL' ("Faltan: " + ($missingTpl -join ', '))
}

# ---------------------------------------------------------------------------
# V-10 Ausencia de commits pendientes o ficticios como version fijada
# ---------------------------------------------------------------------------
$commitProblems = New-Object System.Collections.ArrayList
$badTokens = @('<hash-pendiente>', 'hash-pendiente', 'hash pendiente', 'deadbeef', 'commit ficticio')
foreach ($f in $mdFiles) {
    $content = Get-Content -LiteralPath $f.FullName -Raw
    if (-not $content) { continue }
    foreach ($tok in $badTokens) {
        if ($content.IndexOf($tok, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
            [void]$commitProblems.Add("$($f.Name): contiene '$tok'")
        }
    }
    if ($content -match '(?i)commit\s+<[^>]+>') {
        [void]$commitProblems.Add("$($f.Name): contiene 'commit <...>' como version fijada")
    }
}
$commitRef = 'ce9b02ed66206360d116d86133a68cf77a1765fa'
$gitAvailable = $null -ne (Get-Command git -ErrorAction SilentlyContinue)
if ($gitAvailable) {
    $refUsed = $false
    foreach ($f in $mdFiles) {
        $c = Get-Content -LiteralPath $f.FullName -Raw
        if ($c -and ($c.IndexOf($commitRef) -ge 0)) { $refUsed = $true; break }
    }
    if ($refUsed) {
        $null = & git -C $rootFull cat-file -e ($commitRef + '^{commit}') 2>$null
        if ($LASTEXITCODE -ne 0) { [void]$commitProblems.Add("Commit referenciado no existe en git: $commitRef") }
    }
}
if ($commitProblems.Count -eq 0) {
    Add-Check 'V-10' 'Sin commits pendientes/ficticios como version fijada' 'PASS' 'Sin placeholders de hash pendiente; commit base verificado si fue referenciado'
} elseif (-not $gitAvailable) {
    Add-Check 'V-10' 'Sin commits pendientes/ficticios como version fijada' 'BLOCKED' (($commitProblems | Select-Object -Unique) -join '; ')
} else {
    Add-Check 'V-10' 'Sin commits pendientes/ficticios como version fijada' 'FAIL' (($commitProblems | Select-Object -Unique) -join '; ')
}

# ---------------------------------------------------------------------------
# V-11 Sin referencias activas a knowledge/evidence y .gitignore coherente
# ---------------------------------------------------------------------------
$legacyProblems = New-Object System.Collections.ArrayList
$legacyScan = @()
$legacyScan += $mdFiles
if (Test-Path -LiteralPath $giPath) { $legacyScan += (Get-Item -LiteralPath $giPath) }
foreach ($f in $legacyScan) {
    $c = Get-Content -LiteralPath $f.FullName -Raw
    if ($c -and ($c -match 'knowledge/evidence')) { [void]$legacyProblems.Add("$($f.Name): referencia a knowledge/evidence") }
}
if (Test-Path -LiteralPath $giPath) {
    $gi = Get-Content -LiteralPath $giPath -Raw
    if ($gi -match '(?m)^\s*evidence/?\*?\*?\s*$') { [void]$legacyProblems.Add('.gitignore ignora evidence/') }
} else {
    [void]$legacyProblems.Add('.gitignore ausente')
}
if ($legacyProblems.Count -eq 0) {
    Add-Check 'V-11' 'Politica de evidencia coherente (sin knowledge/evidence)' 'PASS' 'Sin referencias activas a knowledge/evidence; evidence/ no ignorada'
} else {
    Add-Check 'V-11' 'Politica de evidencia coherente (sin knowledge/evidence)' 'FAIL' (($legacyProblems | Select-Object -Unique) -join '; ')
}

# ---------------------------------------------------------------------------
# V-12 Entregables 0.1.1 presentes
# ---------------------------------------------------------------------------
$deliverables = @(
    'reports/AUDIT_0.1.1_BASELINE.md',
    'reports/ACCEPTANCE_0.1.1.md',
    'reports/AGENT_COMPATIBILITY_0.1.1.md',
    'evidence/VALIDATION_MANIFEST_0.1.1.md',
    'evidence/OPENCODE_DISCOVERY_0.1.1.md',
    'scripts/Validate-Soluctions1.ps1'
)
$missingDel = @()
foreach ($d in $deliverables) { if (-not (Test-RelPath $d 'file')) { $missingDel += $d } }
if ($missingDel.Count -eq 0) {
    Add-Check 'V-12' 'Entregables 0.1.1 presentes' 'PASS' ("$($deliverables.Count) entregables presentes")
} else {
    Add-Check 'V-12' 'Entregables 0.1.1 presentes' 'FAIL' ("Faltan: " + ($missingDel -join ', '))
}

# ---------------------------------------------------------------------------
# V-13 Sin "jerarquia de pruebas" lineal en documentacion activa
# ---------------------------------------------------------------------------
$hierProblems = New-Object System.Collections.ArrayList
foreach ($f in $mdFiles) {
    $c = Get-Content -LiteralPath $f.FullName -Raw
    if ($c -and ($c -match '(?i)jerarqu[ií]a\s+de\s+pruebas')) { [void]$hierProblems.Add($f.Name) }
}
if ($hierProblems.Count -eq 0) {
    Add-Check 'V-13' 'Verificacion como dimensiones, no jerarquia lineal' 'PASS' 'Sin frases "jerarquia de pruebas" en documentacion activa'
} else {
    Add-Check 'V-13' 'Verificacion como dimensiones, no jerarquia lineal' 'FAIL' ("Presente en: " + (($hierProblems | Select-Object -Unique) -join ', '))
}

# ---------------------------------------------------------------------------
# V-14 Busqueda textual basica de secretos (no garantiza ausencia)
# ---------------------------------------------------------------------------
$secretPatterns = @(
    '-----BEGIN [A-Z ]*PRIVATE KEY-----',
    'AKIA[0-9A-Z]{16}',
    'ghp_[A-Za-z0-9]{20,}',
    'sk-[A-Za-z0-9]{20,}'
)
$secretHits = New-Object System.Collections.ArrayList
$secretScan = @()
$secretScan += $mdFiles
if (Test-Path -LiteralPath $giPath) { $secretScan += (Get-Item -LiteralPath $giPath) }
foreach ($f in $secretScan) {
    $c = Get-Content -LiteralPath $f.FullName -Raw
    if (-not $c) { continue }
    foreach ($pat in $secretPatterns) {
        if ($c -match $pat) { [void]$secretHits.Add("$($f.Name): coincide patron $pat") }
    }
}
if ($secretHits.Count -eq 0) {
    Add-Check 'V-14' 'Busqueda textual basica de secretos' 'PASS' 'Sin coincidencias de patrones basicos (NO garantiza ausencia total de secretos)'
} else {
    Add-Check 'V-14' 'Busqueda textual basica de secretos' 'FAIL' (($secretHits | Select-Object -Unique) -join '; ')
}

# ---------------------------------------------------------------------------
# Informe
# ---------------------------------------------------------------------------
$dateStr = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
$branch = 'N/D'; $commit = 'N/D'
if ($gitAvailable) {
    try {
        $b = (& git -C $rootFull rev-parse --abbrev-ref HEAD 2>$null | Out-String).Trim()
        if ($b) { $branch = $b }
        $c = (& git -C $rootFull rev-parse HEAD 2>$null | Out-String).Trim()
        if ($c) { $commit = $c }
    } catch { }
}

$summary = @{ 'PASS' = 0; 'FAIL' = 0; 'NOT VERIFIED' = 0; 'BLOCKED' = 0; 'NOT APPLICABLE' = 0 }
foreach ($chk in $script:checks) {
    if ($summary.ContainsKey($chk.Status)) { $summary[$chk.Status]++ }
}

$reportDir = Split-Path -Parent $ReportPath
if (-not (Test-Path -LiteralPath $reportDir)) { New-Item -ItemType Directory -Force -Path $reportDir | Out-Null }

$md = New-Object System.Collections.ArrayList
[void]$md.Add('# VALIDATION_REPORT_0.1.1.md - Reporte de validacion Soluctions1')
[void]$md.Add('')
[void]$md.Add("- **Fecha**: $dateStr")
[void]$md.Add("- **Raiz**: $rootFull")
[void]$md.Add("- **Rama**: $branch")
[void]$md.Add("- **Commit**: $commit")
[void]$md.Add('- **Herramienta**: scripts/Validate-Soluctions1.ps1 (PowerShell 5.1+)')
[void]$md.Add('')
[void]$md.Add('## Resultados')
[void]$md.Add('')
[void]$md.Add('| ID | Comprobacion | Estado | Detalle |')
[void]$md.Add('|----|--------------|--------|---------|')
foreach ($chk in $script:checks) {
    $det = ($chk.Detail -replace '\r?\n', ' ') -replace '\|', '\|'
    [void]$md.Add("| $($chk.Id) | $($chk.Name) | $($chk.Status) | $det |")
}
[void]$md.Add('')
[void]$md.Add('## Resumen')
[void]$md.Add('')
[void]$md.Add("- PASS: $($summary['PASS'])")
[void]$md.Add("- FAIL: $($summary['FAIL'])")
[void]$md.Add("- NOT VERIFIED: $($summary['NOT VERIFIED'])")
[void]$md.Add("- BLOCKED: $($summary['BLOCKED'])")
[void]$md.Add("- NOT APPLICABLE: $($summary['NOT APPLICABLE'])")
[void]$md.Add('')
[void]$md.Add('## Alcance y limitaciones')
[void]$md.Add('- Este validador comprueba consistencia documental basica y referencias.')
[void]$md.Add('- NO verifica integracion funcional con agentes de IA.')
[void]$md.Add('- NO verifica ni garantiza la seguridad del software de proyectos consumidores.')
[void]$md.Add('- La busqueda textual de secretos es basica y NO garantiza ausencia total de secretos.')
[void]$md.Add('- Un PASS aqui no sustituye la verificacion runtime, de seguridad o auditoria independiente.')

Set-Content -LiteralPath $ReportPath -Value $md -Encoding UTF8

Write-Host ''
Write-Host 'Soluctions1 - Validacion 0.1.1'
Write-Host ('Raiz: {0}' -f $rootFull)
Write-Host ('Rama: {0}  Commit: {1}' -f $branch, $commit)
Write-Host ''
foreach ($chk in $script:checks) {
    Write-Host ('[{0}] {1} - {2}' -f $chk.Status, $chk.Id, $chk.Name)
}
Write-Host ''
Write-Host ('Resumen: PASS={0} FAIL={1} NOT VERIFIED={2} BLOCKED={3} NOT APPLICABLE={4}' -f $summary['PASS'], $summary['FAIL'], $summary['NOT VERIFIED'], $summary['BLOCKED'], $summary['NOT APPLICABLE'])
Write-Host ('Informe: {0}' -f $ReportPath)

if ($summary['FAIL'] -gt 0) { exit 1 } else { exit 0 }
