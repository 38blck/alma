function prompt {
	$GitBranch = (git branch --show-current 2> $null)
	$CurrentDir = (Split-Path (Get-Location).Path -Leaf)
	if ($GitBranch) {
		$Host.UI.RawUI.WindowTitle = "PS | $CurrentDir ($GitBranch)"
		return "> "
	}
	else {
		$Host.UI.RawUI.WindowTitle = "PS | $CurrentDir"
		return "> "
	}
}