{ config, ... }:
let
  u = config.username;
in {
  flake.modules.nixos.user = {
    users.users.${u} = {
      isNormalUser = true;
      extraGroups = [ "wheel" "networkmanager" "video" ];
    };
  };

  flake.modules.homeManager.user = {
    home.username = u;
    home.homeDirectory = "/home/${u}";
    home.stateVersion = config.stateVersion;
  };
}
