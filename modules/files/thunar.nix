{
  flake.modules.nixos.thunar = { pkgs, ... }: {
    programs.thunar = {
      enable = true;
      plugins = with pkgs; [ thunar-archive-plugin thunar-volman ];
    };
    programs.xfconf.enable = true;
    services.gvfs.enable = true;
    services.tumbler.enable = true;
  };

  flake.modules.homeManager.thunar = {
    xdg.mimeApps = {
      enable = true;
      defaultApplications."inode/directory" = "thunar.desktop";
    };
  };
}
