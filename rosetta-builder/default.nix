# .dotfiles/modules/rosetta-builder/default.nix
{
  config,
  lib,
  pkgs,
  ...
}:
{
  # Rosetta builder performance settings
  nix-rosetta-builder = {
    enable = true;
    # Reduce resources to avoid VM issues
    cores = 4;
    # Reduce memory allocation
    memory = "6GiB";
    # Reduce disk size to avoid allocation issues
    diskSize = "50GiB";
    # Enable on-demand to save resources when not building
    onDemand = true;
    # Reduce linger time for faster resource recovery
    onDemandLingerMinutes = 60;
    # Performance and cache optimizations
    potentiallyInsecureExtraNixosModule = {
      # Kernel optimizations for large builds
      boot.kernel.sysctl = {
        "vm.max_map_count" = 262144;
        "vm.swappiness" = 10;
      };

      # Nix settings for the Linux VM
      nix.settings = {
        # Existing settings
        sandbox = "relaxed";
        # Expanded substituters for better cache hit rate
        substituters = [
          "https://cache.nixos.org/"
          "https://nix-community.cachix.org"
          "https://portaldefi-demo.cachix.org"
          "https://numtide.cachix.org/"
        ];
        # Corresponding public keys
        trusted-public-keys = [
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "portaldefi-demo.cachix.org-1:AiMxBN0IdlYG803K+oJrxnuO+brWfKFUEXV9mgL6eX0="
          "numtide.cachix.org-1:2ps1kLBUWjxIneOy1Ik6cQjb41X0iXVXeHigGmycPPE="
        ];
        # Performance settings
        max-jobs = 5; # Match cores setting
        cores = 2; # Use all available cores per job
        builders-use-substitutes = true;
        keep-going = true;
        max-silent-time = 1800; # 30 minutes
        timeout = 36000; # 10 hours for large builds
        # Download settings
        http-connections = 50;
        download-attempts = 5;
        connect-timeout = 10;
        # Build settings
        fsync-metadata = false; # Faster at slight safety cost
      };
    };
  };
}
