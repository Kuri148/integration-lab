$counter = 1
$allRepos = @()
do 
{
    for ($i=1; $i -le 3; $i++)
    {
        try{
            $repos = Invoke-RestMethod "https://api.github.invalid"
            break
        }
        catch{
            Write-Host "Error: $($_.Exception.Message)"
            if ($i -lt 3) 
            {
                Start-Sleep -Seconds (5 * $i)
            }
        }
        if ($i -eq 3) {
            throw "Failed to retrieve data for page $counter after 3 attempts."
        }
    }
    $allRepos += $repos
    $counter= $counter + 1
}
while($repos.count -ne 0)

$allRepos | Select-Object -Property Name

#        $repos = Invoke-RestMethod "https://api.github.com/users/kuri148/repos?per_page=10&page=$counter"
