{
  pkgs,
  lib,
  config,
  ...
}:
{
  programs.zellij = {
    enable = true;
    enableZshIntegration = true;
    settings = { };
    # settings = {
    #   theme = "kanagawa";
    #   themes.kanagawa = {
    #     bg = "#DCD7BA";
    #     fg = "#1F1F28";
    #     white = "#090618";
    #     black = "#dcd6ba";
    #     red = "#e82424";
    #     green = "#98bb6c";
    #     yellow = "#e6c384";
    #     blue = "#7fb4ca";
    #     magenta = "#938aa9";
    #     cyan = "#7aa89f";
    #     orange = "#FFA066";
    #   };
    # };
  };

  # Manual config for now
  #
  # default_layout "compact"
  home.file.".config/zellij/config.kdl".text = ''
    show_startup_tips false
    scrollback_editor "vim"

    keybinds {
        unbind "Alt Right"
        unbind "Alt Left"
        unbind "Ctrl Right"
        unbind "Ctrl Left"
        unbind "Alt f"
        unbind "Ctrl n"
        unbind "Ctrl b"

        normal {
            unbind "Alt Right"
            unbind "Alt Left"
            unbind "Ctrl Right"
            unbind "Ctrl Left"
            unbind "Alt f"
            unbind "Ctrl n"
            unbind "Ctrl b"
            unbind "Ctrl h"
            unbind "Ctrl l"

            // Quick modes
            bind "Ctrl j" { SwitchToMode "Resize"; }
            bind "Ctrl o" { SwitchToMode "Session"; }
            bind "Ctrl q" { Quit; }
        }

        resize {
          bind "Esc" { SwitchToMode "Normal"; }
        }

        pane {
          bind "Esc" { SwitchToMode "Normal"; }
        }

        search {
          bind "Esc" { SwitchToMode "Normal"; }
        }
    }

    pane_frames false
    default_layout "compact"

    theme "kanagawa"

    themes {
        kanagawa {
            // bg "#DCD7BA"
            bg "#1F1F28"
            fg "#1F1F28"
            white "#090618"
            black "#dcd6ba"
            red "#e82424"
            green "#98bb6c"
            yellow "#e6c384"
            blue "#7fb4ca"
            magenta "#938aa9"
            cyan "#7aa89f"
            orange "#FFA066"
        }
    }
  '';
}
