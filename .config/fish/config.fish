if status is-interactive
# Commands to run in interactive sessions can go here
alias v="nvim"
alias fc="nvim ~/.config/fish/config.fish"
alias hc="nvim ~/.config/hypr/hyprland.conf"
alias kc="nvim ~/.config/kitty/kitty.conf"
alias wc="nvim ~/.config/waybar/config.jsonc"
alias mc="nvim ~/.config/matugen/config.toml"

fish_add_path ~/.spicetify
end

set fish_greeting ""

# set fish_color_autosuggestion {{colors.outline.default.hex_stripped}}
# set fish_color_cancel -r
# set fish_color_command {{colors.primary.default.hex_stripped}}
# set fish_color_comment {{colors.outline.default.hex_stripped}}
# set fish_color_cwd green
# set fish_color_cwd_root red
# set fish_color_end {{colors.tertiary_fixed_dim.default.hex_stripped}}
# set fish_color_error {{colors.error.default.hex_stripped}}
# set fish_color_escape {{colors.outline.default.hex_stripped}}
# set fish_color_history_current --bold
# set fish_color_host normal
# set fish_color_host_remote yellow
# set fish_color_keyword {{colors.primary.default.hex_stripped}}
# set fish_color_match {{colors.tertiary.default.hex_stripped}}
# set fish_color_normal normal
# set fish_color_operator {{colors.tertiary.default.hex_stripped}}
# set fish_color_option {{colors.source_color.default.hex_stripped}}
# set fish_color_param {{colors.source_color.default.hex_stripped}}
# set fish_color_quote {{colors.secondary.default.hex_stripped}}
# set fish_color_redirection {{colors.source_color.default.hex_stripped}}
#
#
# set fish_color_search_match 'bryellow'  '--background=brblack'
# set fish_color_selection 'white'  '--bold'  '--background=brblack'
# set fish_color_status red
# set fish_color_user brgreen
# set fish_color_valid_path --underline
#
#
# set fish_pager_color_background
# set fish_pager_color_completion normal
# set fish_pager_color_description 'B3A06D'  'yellow'
# set fish_pager_color_prefix 'normal'  '--bold'  '--underline'
# set fish_pager_color_progress 'brwhite'  '--background=cyan'
# set fish_pager_color_secondary_background
# set fish_pager_color_secondary_completion
# set fish_pager_color_secondary_description
# set fish_pager_color_secondary_prefix
# set fish_pager_color_selected_background --background=brblack
# set fish_pager_color_selected_completion
# set fish_pager_color_selected_description
# set fish_pager_color_selected_prefix
#
# Created by `pipx` on 2026-02-09 03:22:07
set PATH $PATH /home/mudia/.local/bin

starship init fish | source

