function tls --wraps='tmux list-sessions' --description 'alias tls tmux list-sessions'
    tmux list-sessions $argv
end
