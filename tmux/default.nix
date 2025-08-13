{...}: {
  programs.tmux = {
    enable = true;
    # The sacred prefix - Ctrl+Space
    #prefix = "C-space";
    baseIndex = 1;
    escapeTime = 0;
    keyMode = "vi";
    # Terminal enlightenment
    terminal = "tmux-256color";
    extraConfig = ''
      # Set mouse scrolling
      set-option -g mouse on
      # Vim scrolling keybinds
      set-window-option -g mode-keys vi
      bind-key -T copy-mode-vi v send -X begin-selection
      bind-key -T copy-mode-vi V send -X select-line
      # Mac
      set -s copy-command 'pbcopy'
      bind-key -T copy-mode-vi y send -X copy-pipe-and-cancel 'pbcopy'
      # Linux
      #set -s copy-command 'xclip -in -selection clipboard'
      #bind-key -T copy-mode-vi y send -X copy-pipe-and-cancel 'xclip -in -selection clipboard'


      # The sacred bindings
      # Universal Navigation - The Art of Movement
      #bind-key -n S-h select-pane -L  # Left
      #bind-key -n S-j select-pane -D  # Down
      #bind-key -n S-k select-pane -U  # Up
      #bind-key -n S-l select-pane -R  # Right
      # CTRL conflicts with terminal clear

      ## Swift Pane Creation - The Art of Space
      #bind-key v split-window -h -c "#{pane_current_path}"  # Vertical
      #bind-key s split-window -v -c "#{pane_current_path}"  # Horizontal

      ## Rapid Window Transit - The Art of Swift Movement
      #bind-key -n C-1 select-window -t 1
      #bind-key -n C-2 select-window -t 2
      #bind-key -n C-3 select-window -t 3
      #bind-key -n C-4 select-window -t 4
      #bind-key -n C-5 select-window -t 5

      ## Resize with Arrow Keys - The Art of Space Manipulation
      bind-key -n C-Left resize-pane -L 2
      bind-key -n C-Right resize-pane -R 2
      bind-key -n C-Up resize-pane -U 2
      bind-key -n C-Down resize-pane -D 2

      ## Session Management - The Art of State
      #bind-key -n M-s choose-session
      #bind-key -n M-w choose-window

      ## Quick Reload - The Art of Rebirth
      #bind-key r source-file ~/.tmux.conf \; display "Reborn."

      ## Status Line - The Art of Awareness
      set -g status-position top

      # Window Aesthetics - The Art of Beauty

      # Modern Terminal Features - The Art of Compatibility
      set -g default-terminal "tmux-256color"
      #set -as terminal-overrides ',*:Smulx=\E[4::%p1%dm'
      #set -as terminal-overrides ',*:Setulc=\E[58::2::%p1%{65536}%/%d::%p1%{256}%/%{255}%&%d::%p1%{255}%&%d%;m'
    '';
  };
}
