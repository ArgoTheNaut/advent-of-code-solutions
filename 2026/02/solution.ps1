<#
.EXAMPLE
	./solution.ps1
.EXAMPLE
	./solution.ps1 -sequence "roygbv"
.EXAMPLE
	./solution.ps1 -sequence "vbgyor"
.EXAMPLE
	./solution.ps1 -sequence "vvvvvv"
#>

param($sequence="")

$cycle = "roygbv" * 4
if($sequence.length -eq 0){
	$sequence = (Get-Content input.txt)
}
$sequence = $sequence  -split("") | where {$_}

$position = "r"

$sequence | % {
	$baseIdx = $cycle.IndexOf($position)
	$nextIdx = $cycle.IndexOf($_, $baseIdx + 1)
	$distance = $nextIdx - $baseIdx
	$position = $_
	$distance
} | Measure -sum | % Sum

