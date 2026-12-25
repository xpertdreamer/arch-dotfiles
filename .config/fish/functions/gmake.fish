function gmake --wraps='make -C (git rev-parse --show-toplevel)' --description 'alias gmake make -C (git rev-parse --show-toplevel)'
    make -C (git rev-parse --show-toplevel) $argv
end
