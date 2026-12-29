{
  flake.modules.homeManager.river = { pkgs, lib, ... }: {
    xdg.configFile."river/init".text = lib.mkAfter ''
      export XDG_CURRENT_DESKTOP=river
      dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
      systemctl --user restart xdg-desktop-portal-wlr xdg-desktop-portal

      riverctl focus-output HDMI-A-1
      riverctl spawn waybar
      riverctl spawn mako
      riverctl spawn "nm-applet --indicator"
      riverctl spawn ${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1
      riverctl spawn "swayidle -w timeout 600 'swaylock -f -c 000000'"
    '';
  };
}
