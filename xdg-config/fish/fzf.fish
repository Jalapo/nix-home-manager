if status is-interactive; and type -q fzf
	set -g FZF_CTRL_R_TIMEFORMAT '%m/%d/%y %I:%M %p'
	fzf --fish | source
end
