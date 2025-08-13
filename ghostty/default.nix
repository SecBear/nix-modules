{
  pkgs,
  lib,
  config,
  ...
}: {
  # https://mynixos.com/home-manager/options/programs.ghostty
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    installVimSyntax = true;
    installBatSyntax = true;

    settings = {
      theme = "vague";
      font-size = "14";
      font-family = "JetBrainsMono";
      # keybind = [];
    };

    themes = {
      kanagawa-wave = {
        palette = [
          "0=#16161d"
          "1=#c34043"
          "2=#76946a"
          "3=#c0a36e"
          "4=#7e9cd8"
          "5=#957fb8"
          "6=#6a9589"
          "7=#c8c093"
          "8=#727169"
          "9=#e82424"
          "10=#98bb6c"
          "11=#e6c384"
          "12=#7fb4ca"
          "13=#938aa9"
          "14=#7aa89f"
          "15=#dcd7ba"
        ];
        background = "1f1f28";
        foreground = "dcd7ba";
        cursor-color = "c8c093";
        selection-background = "2d4f67";
        selection-foreground = "c8c093";
      };
      vague = {
        # Vague for Ghostty
        # -------------------
        # Theme Author: vague2k <ilovedrawing056@gmail.com>
        # Ported by:	skewb1k <skewb1kunix@gmail.com>
        # License:  	MIT License
        # Upstream: 	https://github.com/vague2k/vague.nvim/blob/main/extras/ghostty/vague
        palette = [
          "0=#252530"
          "1=#d8647e"
          "2=#7fa563"
          "3=#f3be7c"
          "4=#6e94b2"
          "5=#bb9dbd"
          "6=#aeaed1"
          "7=#cdcdcd"
          "8=#606079"
          "9=#e08398"
          "10=#99b782"
          "11=#f5cb96"
          "12=#8ba9c1"
          "13=#c9b1ca"
          "14=#bebeda"
          "15=#d7d7d7"
        ];
        background = "#141415";
        foreground = "#cdcdcd";
        cursor-color = "#cdcdcd";
        selection-background = "#252530";
        selection-foreground = "#cdcdcd";
      };
    };
  };
}
