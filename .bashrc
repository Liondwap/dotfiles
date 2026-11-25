#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '


# Added by Antigravity CLI installer
export PATH="/home/admin/.local/bin:$PATH"
# >>> ag-unlocker >>>
[ -r '/home/admin/.config/environment.d/ag-unlocker.conf' ] && { set -a; . '/home/admin/.config/environment.d/ag-unlocker.conf'; set +a; }
# <<< ag-unlocker <<<
