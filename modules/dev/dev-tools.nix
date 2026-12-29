{
  flake.modules.homeManager.dev-tools = { pkgs, ... }: {
    home.packages = with pkgs; [
      gcc
      gnumake
      gdb
      valgrind
      python3
      jdk
    ];
    programs.git = {
      enable = true;
      settings.user = {
        name = "Guilherme";
        email = "guilherme2016pvh@gmail.com";
      };
    };

    programs.gh = {
      enable = true;
      settings.git_protocol = "https";
    };
  };
}
