if (Test-Path data/notes.txt) {
    Write-Output "The file exists."
} else {
    New-Item -ItemType Directory data -Force | Out-Null
    Set-Content -Path data/notes.txt "This is a new file."
    Write-Output "The file has been created."
}