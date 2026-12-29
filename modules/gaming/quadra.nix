{ inputs, ... }:
{
  flake.modules.homeManager.quadra = { pkgs, ... }: {
    home.packages = [
      inputs.quadra.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
