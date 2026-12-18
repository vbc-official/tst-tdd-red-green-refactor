<#
.SYNOPSIS
PowerShell runner for standalone skill repository tst-tdd-red-green-refactor.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/tst-tdd-red-green-refactor'
)

$ErrorActionPreference = 'Stop'
$SkillId = '109'
$SkillSlug = 'tst-tdd-red-green-refactor'
$RepoUrl = 'https://github.com/vbc-official/tst-tdd-red-green-refactor.git'

$RequiredInputs = @(
    @{ Field = 'Requirement Slice'; Detail = 'Concrete behavior or acceptance criterion to implement next.' },
    @{ Field = 'Public Interface'; Detail = 'Expected function signature, class method, or endpoint contract.' },
    @{ Field = 'Test Command'; Detail = 'Fast watch or single-file test runner command (e.g., `vitest run <file>`, `pytest <file>`).' },
    @{ Field = 'Existing Suite'; Detail = 'Current tests that must remain green throughout the cycle.' }
)
$Checklist = @(
    'Incremental tests written before corresponding implementation code.',
    'Verified failing Red state observed prior to each implementation step.',
    'Clean, refactored implementation with zero unused code or speculative branches.',
    'Full test suite passing after final refactor.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Test-Driven Development (Red-Green-Refactor) Workflow'
            Category = 'Testing, Debugging & Quality'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
