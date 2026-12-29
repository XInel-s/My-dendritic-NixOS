{ inputs, config, ... }:
let
  inherit (inputs.self.modules) nixos homeManager;
  u = config.username;
in
{
  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.home-manager.nixosModules.home-manager
      ./_hardware-configuration.nix
      {
        networking.hostName = "nixos";
        system.stateVersion = config.stateVersion;

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "bak";
          users.${u}.imports = with homeManager; [
            user
            river
            yazi
            dev-tools
            obs
            utils
            bat
            foot
            fish
            nvim
            elyprism
            quadra
            spotify
            parsec
            zathura
            mpv
            imv
          ];
        };
      }
    ] ++ (with nixos; [
      librewolf
      base
      user
      audio
      river
      thunar
      fonts
      cursors
      discord
      gaming
      icons
      amd-gpu
      portal
      fish
      disks
    ]);
  };
}
