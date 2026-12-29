{
  flake.modules.nixos.librewolf = { pkgs, ... }: {
    environment.systemPackages = [ 
    pkgs.librewolf 
    ];
  };
}
