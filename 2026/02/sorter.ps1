param($sequence="")
$cycle = "roygbv" * 4
$destinationOrder = "rvbgyo" -split("") | where {$_}
if($sequence.length -eq 0){
	$sequence = (Get-Content input.txt)
}
$sequence = $sequence  -split("") | where {$_}

$position = "r"

$pools = $sequence | Group
$components = $destinationOrder | %{$c = $_;  $c * ($pools | ? {$_.Name -eq $c} | % Count) }
$sequence = $components -join ""
Write-Host $sequence
./distance $sequence

