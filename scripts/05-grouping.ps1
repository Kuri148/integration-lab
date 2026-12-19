$repos = Invoke-RestMethod https://api.github.com/users/kuri148/repos
$repos | Where-Object {$_.language -ne $null}  | Group-Object -Property language -NoElement |  Sort-Object -Property Count -Descending
$repos | Where-Object {$_.language -eq $null} | Select-Object -Property Name
