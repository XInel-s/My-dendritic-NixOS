{
  flake.modules.nixos.base = {
    nix.settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
    };
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
    nixpkgs.config.allowUnfree = true;
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
#
    nix.daemonCPUSchedPolicy = "idle";
    nix.daemonIOSchedClass = "idle";
    nix.settings.cores = 2;
    zramSwap.enable = true;
#
    networking.networkmanager.enable = true;

    time.timeZone = "America/Porto_Velho";
    i18n.defaultLocale = "pt_BR.UTF-8";
    services.xserver.xkb = {
      layout = "us,br";
      variant = ",";
      options = "grp:alt_shift_toggle,caps:escape";
    };
  };
}
