{ config, ... }:
let
  c = config.theme;
in
{
  flake.modules.homeManager.imv =
    { pkgs, ... }:
    {
      programs.imv = {
        enable = true;
        package = pkgs.imv;

        settings = {
          options = {
            background = c.bg;
            foreground = c.fg;
            overlay_font = "Terminus (TTF):12";
            overlay_text_color = "cdd6f4";
            overlay_background_color = "181825";
            overlay_background_alpha = "d9";
            scaling_mode = "shrink";
            loop_input = true;
          };

          binds = {
            h = "pan 50 0";
            j = "pan 0 -50";
            k = "pan 0 50";
            l = "pan -50 0";
            "<Shift+H>" = "prev";
            "<Shift+L>" = "next";
            gg = "goto 1";
            "<Shift+G>" = "goto -1";
            i = "zoom 1";
            o = "zoom -1";
            r = "rotate by 90";
            f = "fullscreen";
            q = "quit";
          };
        };
      };

      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "image/png" = [ "imv.desktop" ];
          "image/jpeg" = [ "imv.desktop" ];
          "image/webp" = [ "imv.desktop" ];
          "image/gif" = [ "imv.desktop" ];
          "image/bmp" = [ "imv.desktop" ];
          "image/tiff" = [ "imv.desktop" ];
          "image/svg+xml" = [ "imv.desktop" ];
        };
      };
    };
}
