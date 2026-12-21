function prompt {
	$GitBranch = (git branch --show-current 2> $null)
	$CurrentDir = (Split-Path (Get-Location).Path -Leaf)
	if ($GitBranch) {
		$Host.UI.RawUI.WindowTitle = "PS | $CurrentDir ($GitBranch)"
		Write-Host " > " -BackgroundColor White -ForegroundColor Black -NoNewLine
		return " "
	}
	else {
		$Host.UI.RawUI.WindowTitle = "PS | $CurrentDir"
		Write-Host " > " -BackgroundColor White -ForegroundColor Black -NoNewLine
		return " "
	}
}