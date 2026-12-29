{ ... }:
{
  flake.modules.homeManager.parsec = { pkgs , ... }: {
    home.packages = with pkgs; [
      parsec-bin
    ];
  };
}
