{ config, ... }:
{
  flake.modules.nixos.fish = { pkgs, ... }: {
    programs.fish.enable = true;
    users.users.${config.username}.shell = pkgs.fish;
  };

  flake.modules.homeManager.fish = {
    programs.fish = {
      enable = true;
      interactiveShellInit = ''
        set fish_greeting
      '';
      shellAliases = {
        ls = "eza --icons -l";
        tree = "eza --tree --icons";
        cat = "bat";
        rebuild = "sudo nixos-rebuild switch --flake ~/meu-nix";
      };
    };
  };
}
