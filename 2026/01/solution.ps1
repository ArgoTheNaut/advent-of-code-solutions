$top = gc ./input.txt | group | Sort-Object -Property count -Descending | select -first 3 | % Name
$r=1; $top | % { $r *= $_}; $r

