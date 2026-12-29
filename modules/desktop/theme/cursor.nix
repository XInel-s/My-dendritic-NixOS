{
  flake.modules.nixos.cursors = { pkgs, lib, ... }:
    let
      dir = ../../../assets/cursors;

      names = builtins.attrNames
        (lib.filterAttrs (_: type: type == "directory") (builtins.readDir dir));

      mk = name: pkgs.runCommandLocal "${name}-cursor" { } ''
        d=$out/share/icons/${name}
        mkdir -p $out/share/icons
        cp -r ${dir + "/${name}"} $d
        chmod -R u+w $d
        [ -f $d/index.theme ] || cp $d/cursor.theme $d/index.theme
      '';
    in
    {
      environment.systemPackages = [ pkgs.bibata-cursors ] ++ map mk names;
    };
}
