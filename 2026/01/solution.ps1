$top = gc ./input.txt | group | Sort-Object -Property count -Descending | select -first 3 | % Name
Write-Host "Top IDs"
$top
$r=1; $top | % { $r *= $_}; $r

$bot = gc ./input.txt | group | Sort-Object -Property count -Descending | select -last 3 | % Name
Write-Host "Bot IDs"
$bot
$r=1; $bot | % { $r *= $_}; $r


