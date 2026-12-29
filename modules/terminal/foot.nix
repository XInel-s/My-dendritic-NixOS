{ config, ... }:
let
  c = config.theme;
in
{
  flake.modules.homeManager.foot = { ... }: {
    programs.foot = {
      enable = true;
      settings = {
        main = {
          font = "Terminus:pixelsize=16";
          pad = "6x4";
        };
        colors-dark = {
          alpha = 1.0;
          background = c.bg;
          foreground = c.fg;
          cursor = "${c.bg} ${c.accent}";
          regular0 = c.bg;
          regular1 = "a38bb8";
          regular2 = "9a94c4";
          regular3 = "c4b5d9";
          regular4 = "8272b0";
          regular5 = "b79ad0";
          regular6 = "9fb0d0";
          regular7 = c.fg;
          bright0 = c.dim;
          bright1 = "c0a8d4";
          bright2 = "b4aedc";
          bright3 = "e0d6ee";
          bright4 = "a090cc";
          bright5 = "d0b4e4";
          bright6 = "b8c8e4";
          bright7 = c.light;
        };
      };
    };
  };
}
