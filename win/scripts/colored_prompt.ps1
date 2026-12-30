function prompt {
	$GitBranch = git branch --show-current 2> $null
	$CurrentDir = Split-Path (Get-Location).Path -Leaf

	function RandomRGB {
		$RedAdditive = Get-Random -Minimum 200 -Maximum 240
		$GreenAdditive = Get-Random -Minimum 200 -Maximum 240
		$BlueAdditive = Get-Random -Minimum 200 -Maximum 240
		return "$RedAdditive;$GreenAdditive;$BlueAdditive"
	}

	if ($GitBranch) {
		return "`e[38;2;0;0;0;48;2;$(RandomRGB)m $CurrentDir($GitBranch) `e[0m > "
	}
	else {
		return "`e[38;2;0;0;0;48;2;$(RandomRGB)m $CurrentDir `e[0m > "
	}
}