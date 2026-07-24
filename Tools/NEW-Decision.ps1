$number = Read-Host "ADR Number"
$title = Read-Host "Title"

.\New-ADR.ps1 -Number $number -Title $title

notepad "Docs/adr/ADR-$("{0:D3}" -f $number)-$($title.ToLower() -replace ' ','-').md"