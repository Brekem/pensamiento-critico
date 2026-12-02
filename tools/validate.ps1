# Comprueba la estructura del plugin. Funciona en Windows PowerShell 5.1 y PowerShell 7 (Linux/macOS/Windows).
# Uso: pwsh tools/validate.ps1 [raiz-del-plugin]
# Sale con codigo 1 si hay algun error. (Sin acentos a proposito: Windows PowerShell 5.1 lee los .ps1 sin BOM como ANSI.)
param([string]$Root = (Join-Path $PSScriptRoot '..'))

$errors = New-Object System.Collections.Generic.List[string]
function Add-Err([string]$msg) { $script:errors.Add($msg) }
function Read-Text([string]$path) { [System.IO.File]::ReadAllText($path) -replace "`r`n", "`n" }
function Get-Frontmatter([string]$path) {
    $text = Read-Text $path
    if (-not $text.StartsWith("---`n")) { return $null }
    $end = $text.IndexOf("`n---", 4)
    if ($end -lt 0) { return $null }
    $fields = @{}
    foreach ($line in $text.Substring(4, $end - 4).Split("`n")) {
        if ($line -match '^([A-Za-z_-]+):\s*(.*)$') { $fields[$Matches[1]] = $Matches[2].Trim() }
    }
    return @{ Fields = $fields; Body = $text.Substring($end + 4) }
}

# Manifiestos
$plugin = $null; $market = $null
try { $plugin = (Read-Text (Join-Path $Root '.claude-plugin/plugin.json')) | ConvertFrom-Json } catch { Add-Err "plugin.json: $($_.Exception.Message)" }
try { $market = (Read-Text (Join-Path $Root '.claude-plugin/marketplace.json')) | ConvertFrom-Json } catch { Add-Err "marketplace.json: $($_.Exception.Message)" }
$version = ''
if ($plugin) {
    if ($plugin.name -notmatch '^[a-z0-9]+(-[a-z0-9]+)*$') { Add-Err "plugin.json: el nombre '$($plugin.name)' debe ser kebab-case" }
    $version = [string]$plugin.version
    if ($version -notmatch '^\d+\.\d+\.\d+$') { Add-Err "plugin.json: la version '$version' debe ser x.y.z" }
    if (-not $plugin.description) { Add-Err 'plugin.json: falta description' }
}
if ($plugin -and $market) {
    if (-not ($market.plugins | Where-Object { $_.name -eq $plugin.name })) { Add-Err "marketplace.json: no hay entrada '$($plugin.name)'" }
    foreach ($p in $market.plugins) {
        if ($p.source -is [string] -and -not (Test-Path (Join-Path $Root $p.source) -PathType Container)) { Add-Err "marketplace.json: source '$($p.source)' no es una carpeta" }
    }
}

# Skills
$skillsDir = Join-Path $Root 'skills'
$skills = @(Get-ChildItem $skillsDir -Directory | ForEach-Object { $_.Name } | Sort-Object)
if ($skills.Count -eq 0) { Add-Err 'skills/: no hay skills' }
$agents = @()
if (Test-Path (Join-Path $Root 'agents')) { $agents = @(Get-ChildItem (Join-Path $Root 'agents') -Filter '*.md' -File | ForEach-Object { $_.BaseName }) }
foreach ($s in $skills) {
    $rel = "skills/$s/SKILL.md"
    $path = Join-Path $skillsDir "$s/SKILL.md"
    if (-not (Test-Path $path)) { Add-Err "${rel}: no existe"; continue }
    $fm = Get-Frontmatter $path
    if (-not $fm) { Add-Err "${rel}: sin frontmatter"; continue }
    if ($fm.Fields['name'] -ne $s) { Add-Err "${rel}: name '$($fm.Fields['name'])' debe coincidir con la carpeta '$s'" }
    $desc = [string]$fm.Fields['description']
    if ($desc.Length -lt 40) { Add-Err "${rel}: description demasiado corta para activarse bien" }
    if ($desc.Length -gt 1024) { Add-Err "${rel}: description de mas de 1024 caracteres" }
    foreach ($m in [regex]::Matches($fm.Body, '`((?:[\w.-]+/)+[\w.-]+\.(?:md|ps1|json))`')) {
        $ref = $m.Groups[1].Value
        $first = $ref.Split('/')[0]
        if ($first -notin @('references', 'templates', 'scripts') -and $first -notin $skills) { continue }
        $ok = (Test-Path (Join-Path $skillsDir "$s/$ref")) -or (Test-Path (Join-Path $skillsDir $ref))
        if (-not $ok) { Add-Err "${rel}: apunta a '$ref', que no existe" }
    }
}

# Referencias cruzadas: todo nombre en backticks que parezca una skill o agente de este plugin debe existir
$known = $skills + $agents
$allMd = Get-ChildItem $Root -Recurse -File -Include '*.md', '*.ejemplo' | Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' }
foreach ($f in $allMd) {
    $t = Read-Text $f.FullName
    foreach ($m in [regex]::Matches($t, '`([a-z]+(?:-[a-z]+)*)`')) {
        $n = $m.Groups[1].Value
        if ($n -eq $plugin.name) { continue }
        if ($n -match '^(mantener|abogado|decid|premort|verific|critic|suger|razon)' -and $n -notin $known) { Add-Err "$($f.Name): menciona '$n', que no es ninguna skill ni agente" }
    }
}

# Agentes y comandos
foreach ($kind in @('agents', 'commands')) {
    $folder = Join-Path $Root $kind
    if (-not (Test-Path $folder)) { continue }
    foreach ($f in Get-ChildItem $folder -Filter '*.md' -File) {
        $rel = "$kind/$($f.Name)"
        $fm = Get-Frontmatter $f.FullName
        if (-not $fm) { Add-Err "${rel}: sin frontmatter"; continue }
        if (-not $fm.Fields['description']) { Add-Err "${rel}: falta description" }
        if ($kind -eq 'agents' -and $fm.Fields['name'] -ne $f.BaseName) { Add-Err "${rel}: name debe coincidir con el nombre del archivo" }
        if ($kind -eq 'commands' -and $f.BaseName -in $skills) { Add-Err "${rel}: duplica la skill del mismo nombre" }
    }
}

# README lista todas las skills
$rp = Join-Path $Root 'README.md'
if (-not (Test-Path $rp)) { Add-Err 'README.md: no existe' }
else { $rt = Read-Text $rp; foreach ($s in $skills) { if ($rt -notmatch "``$([regex]::Escape($s))``") { Add-Err "README.md: no lista la skill '$s'" } } }

# Changelog
$cl = Join-Path $Root 'CHANGELOG.md'
if (-not (Test-Path $cl)) { Add-Err 'CHANGELOG.md: no existe' }
elseif ($version -and -not ((Read-Text $cl).Contains("## $version"))) { Add-Err "CHANGELOG.md: no hay entrada para $version" }

foreach ($e in $errors) { Write-Output "error: $e" }
Write-Output "$($errors.Count) error(es), $($skills.Count) skills"
if ($errors.Count -gt 0) { exit 1 } else { exit 0 }
