{
  inputs,
  config,
  pkgs,
  ...
}:
{
  imports = [
    inputs.nvchad4nix.homeManagerModule
  ];
  programs.nvchad = {
    enable = true;
    extraPackages = with pkgs; [
      nodePackages.bash-language-server
      docker-compose-language-service
      dockerfile-language-server-nodejs
      emmet-language-server
      nixd
      gopls
      (python3.withPackages (
        ps: with ps; [
          python-lsp-server
          flake8
        ]
      ))
    ];
    #extraPlugins = return {
    #  # Extra plugins you want to install, loaded by lazy.nvim
    #};
    extraConfig = ""; # The config written in lua. Loaded after nvchad
    chadrcConfig = ""; # Configuration that replaces chadrc.lua
    hm-activation = true; # Disable to customize config in usual way (cloning repo)
    backup = true;
  };
}
