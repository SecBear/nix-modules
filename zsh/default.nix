{
  pkgs,
  lib,
  config,
  ...
}: {
  home.packages = with pkgs; [
    zsh
    fzf
  ];

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zsh = {
    enable = true;

    dotDir = "/Users/bear/.config/zsh";

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = ''
      export EDITOR="nvim"
      export VISUAL="nvim"

      # Only auto-start Zellij when NOT in VS Code
      if [[ -z $VSCODE_INJECTION && -z $TERM_PROGRAM_VERSION ]]; then
        if command -v zellij &> /dev/null; then
          zellij
        fi
      fi

      # Fix ghostty term emulator on remote hosts
      if [[ "$TERM_PROGRAM" == "ghostty" ]]; then
        export TERM=xterm-256color
      fi

      # Functions (commands)
      function y() {
      	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
      	yazi "$@" --cwd-file="$tmp"
      	IFS= read -r -d ''' cwd < "$tmp"
      	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
      	rm -f -- "$tmp"
      }

      function nxd() {
        if [[ -z "$1" ]]; then
          echo "Usage: nxd <filename>"
          return 1
        fi

        mkdir -p "$(dirname "$1")"
        cat > "$1" << 'EOFNIX'
      # flake.nix
      {
        description = "";
        inputs = {
          nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
          flake-utils.url = "github:numtide/flake-utils";
          # Custom flakes
        };
        outputs = { self, nixpkgs, flake-utils, ... }:
          flake-utils.lib.eachDefaultSystem (system:
            let
              pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
              pythonEnv = pkgs.python3.withPackages (pythonPackages:
                with pythonPackages; [
                  # Specify python packages to include in development shell
                ]
              );
            in
            {
              devShells.default = pkgs.mkShell {
                buildInputs = [
                  pythonEnv # Defined above
                  # Specify packages to include in devshell
                ];

                shellHook = '''';
              };
            }
          );
      }
      EOFNIX
        chmod +x "$1" && hx "$1"
      }
    '';

    shellAliases = {
      cat = "bat";
      cats = "cat --style plain --pager never";
      cd = "z";
      vi = "nvim";
      vim = "nvim";
      ls = "eza --icons";
      ll = "eza --icons -lah";
      l = "eza --icons -la";
      tree = "eza --tree --icons";

      # AWS
      aws-sso-prd = "aws-sso list --sso prd";
      aws-sso-dev = "aws-sso list --sso dev";
      kali = "distrobox enter --root kali-rolling";
      kali-create = "distrobox create --root kalilinux/kali-rolling";
      arch = "distrobox enter --root archlinux";
      arch-create = "distrobox create --root archlinux";
      drs = "sudo darwin-rebuild switch --flake ~/.dotfiles/";

      # Create nix config file
      nxc = ''
        f() { 
                  if [ -z "$1" ]; then
                      echo "Usage: nx <filename>.nix"
                      return 1
                  fi
                  mkdir -p "$(dirname "$1")" && \
                  echo "{ pkgs, lib, config, ... }:
        " > $1 && chmod +x $1 && hx $1; }; f'';

      # Create nix script
      nxs = ''
        f() { 
                  if [ -z "$1" ]; then
                    echo "Usage: nxs <filename>.sh"
                    return 1
                  fi
                  echo "#!/usr/bin/env nix-shell
        #! nix-shell -i bash --pure
        #! nix-shell -p bash <packages> # Seperate packages by space
        #! nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/<commit_hash>.tar.gz

        # Script here
        " > $1 && chmod +x $1 && hx $1; }; f'';

      blueprint = ''nix flake init -t github:numtide/blueprint'';
    };

    plugins = with pkgs; [
      {
        name = "powerlevel10k";
        src = "${zsh-powerlevel10k}/share/zsh-powerlevel10k";
        file = "powerlevel10k.zsh-theme";
      }
      {
        name = "powerlevel10k-config";
        src = ./.;
        file = ".p10k.zsh";
      }
      {
        name = "fzf-zsh";
        src = "${fzf-zsh}/share/zsh/plugins/fzf-zsh";
        file = "fzf-zsh.plugin.zsh";
      }
      #{
      #  name = "sudo-zsh";
      #  src = ./.;
      #  file = "sudo.plugin.zsh";
      #}
      {
        name = "zsh-nix-shell";
        file = "nix-shell.plugin.zsh";
        src = pkgs.fetchFromGitHub {
          owner = "chisui";
          repo = "zsh-nix-shell";
          rev = "v0.8.0";
          sha256 = "1lzrn0n4fxfcgg65v0qhnj7wnybybqzs4adz7xsrkgmcsr0ii8b7";
        };
      }
    ];
  };
}
