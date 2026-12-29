{
  flake.modules.homeManager.yazi = { ... }: {
    programs.yazi = {
      enable = true;
      enableFishIntegration = true;
      shellWrapperName = "y";

      settings = import ./_settings.nix;
      keymap = import ./_keymap.nix;
      theme = import ./_theme.nix;

      plugins = {
        git = ./plugins/git.yazi;
        smart-enter = ./plugins/smart-enter.yazi;
        smart-filter = ./plugins/smart-filter.yazi;
        toggle-pane = ./plugins/toggle-pane.yazi;
        chmod = ./plugins/chmod.yazi;
      };

      initLua = ''
        require("git"):setup()
      '';
    };
  };
}
