#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [[ -z $DISPLAY && $XDG_VTNR -eq 1 ]]; 
then
	exec startx
fi


# Added by Antigravity CLI installer
export PATH="/home/admin/.local/bin:$PATH"
