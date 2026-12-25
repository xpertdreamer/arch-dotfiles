function ls --wraps='eza -al --color=always --group-directories-first --icons=always' --description 'alias ls ls -la --color=auto'
    command ls -la --color=auto $argv
end
