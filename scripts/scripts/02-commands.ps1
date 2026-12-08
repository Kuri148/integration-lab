get-help Invoke-RestMethod -Parameter Uri

Invoke-RestMethod https://api.github.com/users/kuri148 | select-object login, public_repos, created_at