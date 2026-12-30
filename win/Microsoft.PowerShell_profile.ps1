# ---------
# Functions
# ---------

function Set-Documents {
	Set-Location $HOME\Documents
}
Set-Alias -Name sdoc -Value Set-Documents

function Set-Downloads {
	Set-Location $HOME\Downloads
}
Set-Alias -Name sdwn -Value Set-Downloads

function Set-Projects {
	& "$HOME\Scripts\sprj.ps1"
}
Set-Alias -Name sprj -Value Set-Projects

# -------------
# Custom Prompt
# -------------

if ($Env:WT_SESSION -or $Env:TERM_PROGRAM) {
	. "$HOME\Scripts\colored_prompt.ps1"
	Set-PSReadLineOption -PromptText " > "
}