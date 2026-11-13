
# AUTOCOMPLETE COMMANDS
# Git, Docker 
fpath=(~/.docker/completions $fpath)
autoload -Uz compinit && compinit

# SPECIALIZED DEFAUTL PATH
export PATH="$HOME/.local/bin:$PATH"

# Using pip by default
# without `python3 -m pip`
# nor `pip3` 
alias pip="pip3"
