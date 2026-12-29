{
  flake.modules.homeManager.utils = { pkgs, ... }: {
    home.packages = with pkgs; [
      ripgrep
      fd
      jq
      eza
      unzip
      zip
      p7zip
      wget
      fastfetch
      pfetch
    ];
    programs.btop.enable = true;
    programs.fzf.enable = true;
  };
}
