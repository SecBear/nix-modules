{
  pkgs,
  lib,
  config,
  ...
}: {
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true; # Auto-update Homebrew when running darwin-rebuild
      cleanup = "zap"; # Uninstall packages not in config
    };

    # Homebrew packages (brew install)
    brews = [
      # Add CLI tools here
      "coreutils"
      "codex"
    ];

    # Mac App Store apps (install via mas)
    masApps = {
      # "Slack" = 803453959; # Example with app ID
    };

    # Homebrew casks (brew install --cask)
    casks = [
      "discord"
      "slack"
      "ghostty"
      "obsidian"
      "spotify"
      #"docker" # set this in configuration.nix
      "claude"
      "chatgpt"
      "cursor"
      "stremio"
      "zen"
      #"mullvadvpn"
      "raycast"
      "adobe-acrobat-reader"
      # "ollama" # set in configuration.nix
      "lm-studio"
      "zed"
      "rio"
      # Add other GUI applications here
    ];

    # Additional Homebrew taps (brew tap)
    taps = [
    ];
  };
}
