{
  flake.modules.nixos.disks = {
    services.lvm.enable = true;

    fileSystems."/games" = {
      device = "/dev/vg_games/lv_games";
      fsType = "ext4";
      options = [ "noatime" "nofail" "x-systemd.device-timeout=10s" ];
    };

    services.fstrim.enable = true;
  };
}
