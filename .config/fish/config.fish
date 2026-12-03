function fish_user_key_bindings
    bind --erase --all --preset

    bind '' self-insert
    bind space self-insert expand-abbr
    bind ';' self-insert expand-abbr
    bind '|' self-insert expand-abbr
    bind '&' self-insert expand-abbr
    bind '>' self-insert expand-abbr
    bind '<' self-insert expand-abbr
    bind ')' self-insert expand-abbr
    bind shift-enter 'commandline -i \\n (commandline --search-field >/dev/null && echo --search-field)' expand-abbr
    bind alt-enter   'commandline -i \\n (commandline --search-field >/dev/null && echo --search-field)' expand-abbr

    bind enter execute
    bind ctrl-enter execute
    bind ctrl-l 'status test-terminal-feature scroll-content-up && commandline -f scrollback-push' clear-screen
    bind ctrl-c clear-commandline
    bind ctrl-d delete-or-exit
    bind ctrl-z undo
    bind ctrl-shift-z redo
    bind ctrl-r history-pager
    bind ctrl-s pager-toggle-search
    bind escape cancel
    bind tab complete
    bind shift-tab complete-and-search

    bind right forward-char
    bind left backward-char
    bind ctrl-right forward-token
    bind ctrl-left backward-token
    bind shift-right forward-bigword
    bind shift-left backward-bigword
    bind alt-right nextd-or-forward-word
    bind alt-left prevd-or-backward-word

    bind down down-or-search
    bind up up-or-search

    bind delete delete-char
    bind backspace backward-delete-char
    bind alt-backspace backward-kill-word
    bind alt-delete kill-word
    bind ctrl-backspace backward-kill-token
    bind ctrl-delete kill-token

    bind alt-s 'for cmd in sudo doas please run0; if command -q $cmd; fish_commandline_prepend $cmd; break; end; end'
    bind alt-h __fish_man_page
    bind alt-p __fish_paginate
    bind alt-e edit_command_buffer
    
    bind end end-of-line
    bind home beginning-of-line

    # debatable
    bind pageup beginning-of-history
    bind pagedown end-of-history
    bind alt-up history-token-search-backward
    bind alt-down history-token-search-forward
    bind alt-. history-token-search-backward
end

function fish_prompt
    set_color -f white -b blue --bold
    echo -n ' '(prompt_pwd)' '
    if test "$SSH_CLIENT" != ''
        set_color -f white -b red --bold
        echo -n ' '(hostname)' '
    end
    set_color -f white -b green --bold
    echo -n ' λ '
    set_color normal
    echo -n ' '
end

function cp --wraps=cp --description "Safer 'cp' alias"
    command cp --update=none-fail $argv
end
function mv --wraps=mv --description "Safer 'mv' alias"
    command mv --update=none-fail $argv
end
function ls --wraps=ls --description "Friendlier 'ls' default"
    command ls --color=auto --group-directories-first \
               --human-readable --quoting-style=literal \
               --indicator-style=classify -v \
               $argv
end
function cal --wraps=cal --description "Sane 'cal' default"
    command cal --monday $argv
end
function ffmpeg --wraps=ffmpeg --description "Sane 'ffmpeg' default"
    command ffmpeg -hide_banner $argv
end

function multicd
    echo cd (string repeat -n (math (string length -- $argv[1]) - 1) ../)
end
abbr --add dotdot --regex '^\.\.+$' --function multicd

function show_cmd_duration --on-event fish_postexec
    test "$CMD_DURATION" -lt 5000; and return
    set -l h (math -s 0 -m round "$CMD_DURATION / (1000 * 60 * 60)")
    set -l m (math -s 0 -m round "$CMD_DURATION / (1000 * 60) % 60")
    set -l s (math -s 0 -m round "$CMD_DURATION / 1000 % 60")
    
    # Print in yellow/dim text on its own line
    set_color -f white -b magenta --bold
    echo -n ' ⏱ '
    if test $h -gt 0
        echo -n $h'h'(string pad -w 2 -c 0 $m)'m'
    else if test $m -gt 0 
        echo -n $m'm'(string pad -w 2 -c 0 $s)'s'
    else
        echo -n $s's'
    end
    echo ' '
    set_color normal
end

abbr --add k kak
abbr --add g git
abbr --add j jj

set -g fish_greeting
set -g -x EDITOR kak
set -g -x KAKOUNE_POSIX_SHELL /bin/dash
