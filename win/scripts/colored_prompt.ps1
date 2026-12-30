function prompt {
	$GitBranch = git branch --show-current 2> $null
	$CurrentDir = Split-Path (Get-Location).Path -Leaf

	function RandomRGB {
		function RandomAdd {Get-Random -Minimum 220 -Maximum 250}
		return "$(RandomAdd);$(RandomAdd);$(RandomAdd)"
	}

	if ($GitBranch) {
		return "`e[38;2;0;0;0;48;2;$(RandomRGB)m $CurrentDir($GitBranch) `e[0m > "
	}
	else {
		return "`e[38;2;0;0;0;48;2;$(RandomRGB)m $CurrentDir `e[0m > "
	}
}