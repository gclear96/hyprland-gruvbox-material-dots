# fish_config theme choose gruvbox
set -x BAT_THEME ansi
set -x EDITOR nvim
set -x fish_greeting ""
starship init fish | source
if status is-interactive
    # Commands to run in interactive sessions can go here
    #    if not set -q NO_FETCH
    #   nitch
    # end
end

fish_vi_key_bindings

if status is-login && uwsm check may-start
    exec uwsm start hyprland.desktop
end

# Created by `pipx` on 2025-08-21 12:27:41
set PATH $PATH /home/gyarepyon/.local/bin

alias ls 'eza -a --icons --group-directories-first'
alias cat 'bat -pp'
alias dotfiles 'git --git-dir="$HOME/.dotfiles" --work-tree="$HOME"'
