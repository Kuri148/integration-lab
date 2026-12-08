$repos = Invoke-RestMethod https://api.github.com/users/kuri148/repos                           

$repos | Select-Object name, language, updated_at | ConvertTo-Json | Set-Content data/repos.json

Get-Content ./data/repos.json -Raw | ConvertFrom-Json | Select-Object -First 5
