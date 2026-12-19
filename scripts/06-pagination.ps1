$counter = 1
$allRepos = @()
do {
$repos = Invoke-RestMethod "https://api.github.com/users/kuri148/repos?per_page=10&page=$counter"
$allRepos += $repos
$counter= $counter + 1}
while($repos.count -ne 0)
