# ======================================================
# Planetary Transmitter - Development Session Creator
# ======================================================

$today = Get-Date -Format "yyyy-MM-dd"

$folder = "Docs\DevLog"

if (!(Test-Path $folder)) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

$file = Join-Path $folder "$today.md"

if (Test-Path $file) {
    Write-Host ""
    Write-Host "Session already exists:"
    Write-Host $file -ForegroundColor Yellow

    notepad $file
    exit
}

$template = @"
# Development Session - $today

---

## Session Goal

Describe what you want to accomplish today.

---

## Current Milestone

Example:
Beam Infrastructure

---

## Current Branch

main

---

## Current Version

v0.1.0

---

## Tasks

- [ ]

- [ ]

- [ ]

---

## Decisions Made

None yet.

---

## Bugs Found

None.

---

## Commits

-

---

## Next Session

-

---

## Notes

-

"@

$template | Set-Content $file

Write-Host ""
Write-Host "Created:"
Write-Host $file -ForegroundColor Green

notepad $file