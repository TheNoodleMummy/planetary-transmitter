
param(
    [Parameter(Mandatory=$true)]
    [int]$Number,

    [Parameter(Mandatory=$true)]
    [string]$Title
)

$Folder = "Docs/adr"

if (!(Test-Path $Folder)) {
    New-Item -ItemType Directory -Path $Folder | Out-Null
}

$FileName = ("ADR-{0:D3}-{1}.md" -f $Number, ($Title.ToLower() -replace " ", "-"))
$Path = Join-Path $Folder $FileName

$Date = Get-Date -Format "yyyy-MM-dd"

$template = @"
# ADR-$("{0:D3}" -f $Number): $Title

**Status:** Accepted

**Date:** $Date

---

## Context

Describe the problem that led to this decision.

---

## Decision

Describe the chosen solution.

---

## Rationale

Explain why this solution was selected.

---

## Alternatives Considered

### Option 1

Advantages:

-

Disadvantages:

-

### Option 2

Advantages:

-

Disadvantages:

-

---

## Consequences

Positive:

-

Negative:

-

---

## Notes

Additional implementation notes.

"@

$template | Set-Content $Path

Write-Host ""
Write-Host "Created:"
Write-Host $Path -ForegroundColor Green