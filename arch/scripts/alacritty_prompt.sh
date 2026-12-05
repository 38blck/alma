custom_prompt() {
	# Window title
	PS1="\[\033]2;Alacritty | 󰀄 \u@\h | 󰉋 \W"
	if [[ $(git branch --show-current 2> /dev/null) ]]; then
		PS1+=" ($(git branch --show-current))\007\]"
	else
		PS1+="\007\]"
	fi
	# Prompt
	PS1+="\[\e[30;107m\]"
	PS1+=' \$ '
	PS1+="\[\e[49;97m\]\[\e[0m\] "
}

custom_prompt
unset custom_prompt
