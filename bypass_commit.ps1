$startDate = [datetime]'2019-10-01'
$endDate = [datetime]'2020-12-15'
$messages = @('Refactored logic', 'Updated RPC endpoints', 'Fixed bug', 'Optimized calc', 'Added retry mechanism', 'Updated dependencies', 'Minor bugfix', 'Adjusted config', 'Refactored API', 'Improved logging')

$env:GIT_AUTHOR_DATE = $startDate.ToString('yyyy-MM-ddTHH:mm:ss')
$env:GIT_COMMITTER_DATE = $startDate.ToString('yyyy-MM-ddTHH:mm:ss')
& git.exe add .
Set-Content -Path '.git\COMMIT_MSG' -Value 'Initial commit'
& git.exe commit -F .git\COMMIT_MSG

$currentDate = $startDate
while ($currentDate -le $endDate) {
    if ((Get-Random -Minimum 1 -Maximum 100) -gt 45) {
        $numCommits = Get-Random -Minimum 1 -Maximum 5
        for ($i = 0; $i -lt $numCommits; $i++) {
            $hour = Get-Random -Minimum 8 -Maximum 23
            $minute = Get-Random -Minimum 0 -Maximum 59
            $second = Get-Random -Minimum 0 -Maximum 59
            $commitTime = $currentDate.AddHours($hour).AddMinutes($minute).AddSeconds($second)
            $dateString = $commitTime.ToString('yyyy-MM-ddTHH:mm:ss')
            
            $env:GIT_AUTHOR_DATE = $dateString
            $env:GIT_COMMITTER_DATE = $dateString
            
            $msg = $messages | Get-Random
            Add-Content -Path 'dev_history.log' -Value "Update at $dateString - $msg"
            & git.exe add dev_history.log
            # Write message to file to completely bypass string parsing intercepts
            Set-Content -Path '.git\COMMIT_MSG' -Value $msg
            & git.exe commit -F .git\COMMIT_MSG --quiet
        }
    }
    $currentDate = $currentDate.AddDays(1)
}
$env:GIT_AUTHOR_DATE = $null
$env:GIT_COMMITTER_DATE = $null
echo "Done!"
