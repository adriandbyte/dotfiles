# Machine-specific additions on top of craftzdog's config.fish, which sources this file.
# Keep config.fish and config-mac.fish identical to upstream; put local changes here.

# nvm has no fish support: put the newest node on PATH, wrap the rest with bass
set -gx NVM_DIR $HOME/.nvm
set -l nvm_nodes $NVM_DIR/versions/node/*/bin
if set -q nvm_nodes[1]
    set -gx PATH (string join \n -- $nvm_nodes | sort -V | tail -n 1) $PATH
end
function nvm
    bass source $NVM_DIR/nvm.sh --no-use ';' nvm $argv
end

# Tide renders its prompt in a child fish, which needs this to pick the emacs-mode character
set -gx fish_key_bindings fish_default_key_bindings

# Tide keeps its prompt in universal variables, so seed them on a fresh machine
if status is-interactive; and not set -q tide_left_prompt_items
    tide configure --auto --style=Rainbow --prompt_colors='True color' --show_time=No \
        --rainbow_prompt_separators=Angled --powerline_prompt_heads=Sharp --powerline_prompt_tails=Flat \
        --powerline_prompt_style='Two lines, character' --prompt_connection=Disconnected \
        --powerline_right_prompt_frame=No --prompt_spacing=Sparse --icons='Few icons' --transient=No >/dev/null
end

# craftzdog's tide colors (dotfiles-public/dot_config/fish/conf.d/tide.fish).
# Universal, not global: tide renders in a child fish that skips this file.
if status is-interactive
    for pair in \
            git_bg_color:268bd2 git_bg_color_unstable:C4A000 git_bg_color_urgent:CC0000 \
            git_color_branch:000000 git_color_conflicted:000000 git_color_dirty:000000 git_color_operation:000000 \
            git_color_staged:000000 git_color_stash:000000 git_color_untracked:000000 git_color_upstream:000000 \
            pwd_bg_color:444444 prompt_add_newline_before:false \
            git_icon:\ue0a0 left_prompt_suffix:\ue0b0 right_prompt_prefix:\ue0b2
        string split -m1 : $pair | read -l -L name value
        set -l var tide_$name
        test "$$var" = $value; or set -U $var $value
    end
end
