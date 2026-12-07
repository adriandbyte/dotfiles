{ config, pkgs, user, ... }:

let
  dotfiles = "${config.home.homeDirectory}/.dotfiles";
in

{
  home.username = user;
  home.homeDirectory = "/Users/${user}";
  home.stateVersion = "24.11";
  home.packages = with pkgs; [
    # cli i use constantly
    ripgrep   # fast search
    fd        # fast find
    fzf       # fuzzy finder
    jq        # json on the command line
    lazygit
    neovim
    tree-sitter  # builds parsers for nvim-treesitter
    delta        # git pager
    eza          # ls replacement
    ghq          # git repo organizer
    tmux
    tig
    btop
    tree
    pi-coding-agent  # `pi` ai coding agent (pi.dev)
    # extra Nerd Fonts to try with /dotfiles:set-font (active font: font-plemol-jp-nf cask in configuration.nix)
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
  ];
  fonts.fontconfig.enable = true;
  home.sessionVariables.EDITOR = "nvim";
  home.shellAliases = {
    ".." = "cd ..";
    add = "git add .";
    push = "git push";
    pull = "git pull";
    m = "git switch main";
    cc = "claude --dangerously-skip-permissions";
    co = "codex --full-auto";
    # update every nix input then rebuild the machine
    update = "cd ~/.dotfiles && nix flake update && ./rebuild.sh";
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;      # ghost text from history
    syntaxHighlighting.enable = true;  # commands turn green when valid
    initContent = ''
      bindkey '^f' autosuggest-accept

      # nvm: zsh does not source ~/.profile, so load it here
      export NVM_DIR="$HOME/.nvm"
      [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
    '';
  };

  programs.fish = {
    enable = true;
    shellInit = "source ${dotfiles}/home/.config/fish/config.fish";
    plugins = map (name: { inherit name; src = pkgs.fishPlugins.${name}.src; }) [
      "z"
      "tide"
      "fzf-fish"
      "bass"
    ];
  };

  # cat replacement, fzf previews. Themes land in bat's cache, which delta reads too.
  programs.bat = {
    enable = true;
    config.theme = "Solarized (dark)";
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = false;  # fish uses tide
    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$cmd_duration$line_break$character";
      character = {
        success_symbol = "[❯](purple)";
        error_symbol = "[❯](red)";
      };
      cmd_duration.format = "[$duration]($style) ";
    };
  };

  # Edit-in-place: the real file stays in my repo, ~/.config just points at it.
  home.file.".claude/settings.json".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.claude/settings.json";

  home.file.".config/wezterm".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/wezterm";

  home.file.".config/nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/nvim";

  home.file.".config/herdr".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/herdr";

  home.file.".config/sketchybar".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/sketchybar";

  home.file.".config/ghostty".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/ghostty";

  home.file.".config/tmux".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/tmux";

  home.file.".config/lazygit".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/lazygit";

  home.file.".config/gwq".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/gwq";

  home.file.".config/git/aliases.gitconfig".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/git/aliases.gitconfig";

  home.file.".config/git/core.gitconfig".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/git/core.gitconfig";

  home.file.".config/git/delta.gitconfig".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/git/delta.gitconfig";

  home.file.".config/git/ghq.gitconfig".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/git/ghq.gitconfig";

  home.file.".config/fish/functions/claude_commit.fish".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/fish/functions/claude_commit.fish";

  home.file.".config/fish/functions/cpwd.fish".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/fish/functions/cpwd.fish";

  home.file.".config/fish/functions/envsource.fish".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/fish/functions/envsource.fish";

  home.file.".config/fish/functions/fish_user_key_bindings.fish".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/fish/functions/fish_user_key_bindings.fish";

  home.file.".config/fish/functions/fzf_change_directory.fish".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.config/fish/functions/fzf_change_directory.fish";

  home.file."bin/herdr-move-workspace".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/bin/herdr-move-workspace";

  home.file."bin/ide".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/bin/ide";

  home.file.".czrc".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/.czrc";

  home.file.".claude/CLAUDE.md".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/AGENTS.md";
  home.file.".codex/AGENTS.md".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/AGENTS.md";
  home.file.".config/opencode/AGENTS.md".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/AGENTS.md";
}
