{
  pkgs,
  lib,
  config,
  ...
}:

let
  customExtensions = pkgs.vscode-utils.extensionsFromVscodeMarketplace [
    {
      name = "kanagawa-vscode-color-theme";
      publisher = "metaphore";
      version = "0.5.0";
      sha256 = "sha256-Os4v1zXnr+WLXyvjS8qgf3UOJHGd4lmCczjVaCArXtA=";
    }
    # Add more custom extensions as needed
  ];
in
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode; # or pkgs.vscodium if you use that
    profiles.default = {
      userSettings = {
        "terminal.integrated.fontFamily" = "FiraCode Nerd Font Mono";
        "editor.tabSize" = 2;
        "editor.fontSize" = 15;
        "workbench.iconTheme" = "vscode-icons-mac";
        "workbench.colorTheme" = "Kanagawa Wave";
        "terminal.integrated.defaultProfile" = "zsh";
        "[nix]" = {
          "editor.defaultFormatter" = "kamadorueda.alejandra";
          "editor.formatOnPaste" = true;
          "editor.formatOnSave" = true;
          "editor.formatOnType" = false;
        };
        "alejandra.program" = "/nix/store/mz4xxwb11aqlv3h2cagrbjz0bbmj8sa3-mono-dir/bin/alejandra";
      };
      extensions =
        with pkgs.vscode-extensions;
        [
          vscodevim.vim
          yzhang.markdown-all-in-one
          hashicorp.hcl
          hashicorp.terraform
          ms-python.python
          golang.go
          mkhl.direnv
        ]
        ++ customExtensions;
    };
  };
}
