{ ... }:
{
  flake.modules.nixos.portal =
    { pkgs, ... }:
    {
      xdg.portal = {
        enable = true;
        wlr.enable = true;
        wlr.settings.screencast = {
          chooser_type = "simple";
          chooser_cmd = "${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or";
        };
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        config.river = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
        };
      };

      environment.systemPackages = [
        (pkgs.writeShellScriptBin "som-do-pc" ''
          exec ${pkgs.pipewire}/bin/pw-loopback \
            --capture-props='stream.capture.sink=true' \
            --playback-props='media.class=Audio/Source node.name=som_do_pc node.description="Som do PC"'
        '')
      ];
    };
}
