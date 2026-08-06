[CmdletBinding()]
param(
  [Parameter(Position = 0)]
  [string]$SkillPath = (Split-Path -Parent $PSScriptRoot),
  [int]$MaxDescriptionLength = 600,
  [int]$MaxReferenceAgeDays = 90
)

$ErrorActionPreference = 'Stop'
$SkillPath = (Resolve-Path -LiteralPath $SkillPath).Path
$errors = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()
$skillFile = Join-Path $SkillPath 'SKILL.md'

if (-not (Test-Path -LiteralPath $skillFile)) { throw "SKILL.md not found: $SkillPath" }

$content = Get-Content -Raw -LiteralPath $skillFile
$frontmatter = [regex]::Match($content, '(?s)^---\r?\n(.*?)\r?\n---')
if (-not $frontmatter.Success) {
  $errors.Add('SKILL.md must begin with YAML frontmatter.')
} else {
  $fields = @{}
  foreach ($line in ($frontmatter.Groups[1].Value -split "`r?`n")) {
    if ($line -match '^([A-Za-z][A-Za-z0-9_-]*):\s*(.*)$') { $fields[$Matches[1]] = $Matches[2].Trim() }
  }
  if (@($fields.Keys | Where-Object { $_ -notin @('name', 'description') }).Count -gt 0) { $errors.Add('Frontmatter may contain only name and description.') }
  if (-not $fields.ContainsKey('name') -or [string]::IsNullOrWhiteSpace($fields['name'])) { $errors.Add('Missing frontmatter name.') }
  if (-not $fields.ContainsKey('description') -or [string]::IsNullOrWhiteSpace($fields['description'])) { $errors.Add('Missing frontmatter description.') }
  if ($fields['name'] -ne (Split-Path -Leaf $SkillPath)) { $errors.Add('Frontmatter name must match the skill folder name.') }
  if ($fields['name'] -notmatch '^[a-z0-9-]{1,63}$') { $errors.Add('Skill name must use lowercase letters, digits, and hyphens only.') }
  if ($fields['description'].Length -gt $MaxDescriptionLength) { $warnings.Add("Description is $($fields['description'].Length) characters; keep it under $MaxDescriptionLength when practical.") }
}

foreach ($match in [regex]::Matches($content, '\]\((?!https?://|#)([^)#]+)\)')) {
  $target = $match.Groups[1].Value
  if (-not (Test-Path -LiteralPath (Join-Path $SkillPath $target))) { $errors.Add("Broken local Markdown link: $target") }
}

$referenceDir = Join-Path $SkillPath 'references'
if (Test-Path -LiteralPath $referenceDir) {
  $linked = [regex]::Matches($content, '\]\((references/[^)#]+\.md)\)') | ForEach-Object { $_.Groups[1].Value.Replace('/', '\') }
  Get-ChildItem -LiteralPath $referenceDir -File -Filter '*.md' | ForEach-Object {
    if ((Join-Path 'references' $_.Name) -notin $linked) { $warnings.Add("Unlinked reference: references/$($_.Name)") }
  }
}

$sourcesFile = Join-Path $referenceDir 'official-sources.md'
if (Test-Path -LiteralPath $sourcesFile) {
  $sourceText = Get-Content -Raw -LiteralPath $sourcesFile
  $dateMatch = [regex]::Match($sourceText, '(?im)^Last checked:\s*(\d{4}-\d{2}-\d{2})\b')
  if (-not $dateMatch.Success) {
    $warnings.Add('official-sources.md has no “Last checked: YYYY-MM-DD” marker.')
  } elseif (((Get-Date) - [datetime]::ParseExact($dateMatch.Groups[1].Value, 'yyyy-MM-dd', $null)).Days -gt $MaxReferenceAgeDays) {
    $warnings.Add("official-sources.md is older than $MaxReferenceAgeDays days.")
  }
}

Write-Output "Audited: $SkillPath"
Write-Output "Errors: $($errors.Count)  Warnings: $($warnings.Count)"
$errors | ForEach-Object { Write-Output "ERROR: $_" }
$warnings | ForEach-Object { Write-Output "WARNING: $_" }
if ($errors.Count -gt 0) { exit 1 }
