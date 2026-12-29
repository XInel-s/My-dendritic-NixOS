{ config, ... }:
{
  flake.modules.nixos.river = { pkgs, ... }: {
    programs.river-classic.enable = true;

    services.displayManager.sddm = {
      enable = true;
      wayland = {
        enable = true;
        compositor = "weston";
      };
    };

    security.polkit.enable = true;
    security.pam.services.swaylock = { };
    services.udisks2.enable = true;
    programs.dconf.enable = true;

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    qt = {
      enable = true;
      platformTheme = "gnome";
      style = "adwaita-dark";
    };
  };

  flake.modules.homeManager.river = { pkgs, lib, ... }:
    let
      v = {
        mod = "Super";
        term = "foot";
        colors = config.theme;
        cursor = "cz-Hickson-White";
        cursorSize = 20;
        kbLayouts = "us,br";
        kbToggle = "grp:alt_shift_toggle,caps:escape";
      };
      args = { inherit pkgs lib v; };
    in
    {
      home.packages = with pkgs; [
        swaybg swaylock swayidle
        grim slurp wl-clipboard
        mako
        networkmanagerapplet
        pavucontrol
        polkit_gnome
        wlr-randr
      ];

      programs.bemenu.enable = true;

  programs.waybar = {
    enable = true;
    settings.main = {
      #output = "DP-1";
      layer = "top";
      position = "top";
      height = 18;
      spacing = 0;
      modules-left = [ "river/tags" "custom/sep" "river/window" ];
      modules-right = [ "tray" "pulseaudio" "clock" ];
      "custom/sep" = {
        format = "|";
        tooltip = false;
      };
      pulseaudio = {
        format = "vol {volume}%";
        format-muted = "vol muted";
        on-click = "pavucontrol";
        tooltip = false;
      };
      network = {
        format-ethernet = "{ifname} {ipaddr}";
        format-wifi = "{essid} {signalStrength}%";
        format-disconnected = "offline";
        tooltip = false;
      };
      clock = {
        format = "{:%a %b %d %H:%M:%S %Z %Y}";
        interval = 1;
        tooltip = false;
      };
    };
  };
      home.pointerCursor = {
        name = v.cursor;
        package = pkgs.bibata-cursors;
        size = v.cursorSize;
        gtk.enable = true;
        x11.enable = true;
      };

      gtk = {
        enable = true;
        theme = {
          name = "Adwaita-dark";
          package = pkgs.gnome-themes-extra;
        };
        iconTheme.name = "pixora-dark";
      };
      dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

      xdg.configFile."river/init" = {
        executable = true;
        text = lib.concatStringsSep "\n" [
          "#!/bin/sh"
          (import ./_default.nix args)
          (import ./_keybinds.nix args)
          (import ./_layout.nix args)
          (import ./_outputs.nix args)
          (import ./_rules.nix args)
        ];
      };
    };
}
