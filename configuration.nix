{ pkgs, user, ... }:

{
  # Determinate already manages the Nix daemon, so nix-darwin shouldn't.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin"; # use x86_64-darwin for Intel CPU

  # Registers fish in /etc/shells so `chsh` accepts it.
  programs.fish.enable = true;
  environment.shells = [ pkgs.zsh pkgs.fish ];

  system.primaryUser = user;
  users.users.${user} = {
    home = "/Users/${user}";
  };
  system.stateVersion = 6;
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;          # fast key repeat
      InitialKeyRepeat = 15;  # short delay before repeat
      _HIHideMenuBar = true;  # auto-hide the menu bar
      AppleShowAllExtensions = true;
    };
    dock.autohide = true;
    finder.FXPreferredViewStyle = "Nlsv";  # list view by default
    # Hide desktop icons via WindowManager; CreateDesktop = false would also
    # disable the desktop itself and break right-click on it.
    WindowManager.StandardHideDesktopIcons = true;  # clean desktop
    trackpad.Clicking = true;              # tap to click
  };
  nix-homebrew = {
    enable = true;
    autoMigrate = true;
    inherit user;
  };
  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";  # remove anything not listed here
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force" ];
    taps = [
      "anomalyco/tap"
      "d-kuro/tap"
      "felixkratz/formulae"
    ];
    brews = [
      "gh"
      "libpq"
      "uv"
      "herdr"
      "d-kuro/tap/gwq"
      "anomalyco/tap/opencode"
      "felixkratz/formulae/sketchybar"
    ];
    casks = [
      "wezterm"
      "ghostty"
      "font-plemol-jp-nf" # the font everything renders in (ghostty, wezterm, sketchybar)
      "claude-code"
    ];
  };
}
