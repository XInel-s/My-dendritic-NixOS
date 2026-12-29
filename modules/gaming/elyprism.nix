{ inputs, ... }:
{
  flake.modules.homeManager.elyprism = { pkgs, ... }: {
    home.packages = [
      inputs.elyprism.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
