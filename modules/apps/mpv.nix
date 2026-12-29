{
  flake.modules.homeManager.mpv = {
    programs.mpv = {
      enable = true;
      config = {
        vo = "gpu";
        hwdec = "auto-safe";
        ao = "pipewire";
      };
    };
    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "video/mp4" = "mpv.desktop";
        "video/x-matroska" = "mpv.desktop";
        "video/webm" = "mpv.desktop";
        "audio/mpeg" = "mpv.desktop";
        "audio/flac" = "mpv.desktop";
        "audio/ogg" = "mpv.desktop";
      };
    };
  };
}
