{...}: {
  programs.alacritty = {
    enable = true;
    settings = {
      env.TERM = "xterm-256color";
      window = {
        padding.x = 4;
        padding.y = 4;
        decorations = "none";
        startup_mode = "Maximized";
        dynamic_padding = true;
      };
      font = {
        normal.family = "JetBrainsMono Nerd Font";
        size = 14.0;
        offset.y = 4;
        offset.x = 0;
      };
      macos_option_as_alt = true;
    };
  };
}
