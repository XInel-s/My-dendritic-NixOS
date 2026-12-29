# The "nvim" aspect. The _* pieces are plain files read here (import-tree ignores "_").
{
  flake.modules.homeManager.nvim = { pkgs, ... }:
    let
      lua = files: builtins.concatStringsSep "\n" (map builtins.readFile files);
    in
    {
      programs.neovim = {
        enable = true;
        defaultEditor = true;
        viAlias = true;
        vimAlias = true;

        # tools nvim calls
        extraPackages = with pkgs; [
          clang-tools   # clangd (C/C++)
          nil           # Nix language server
          ripgrep       # telescope live grep
          fd            # telescope file finder
          wl-clipboard
          gcc           # treesitter
        ];

        plugins = import ./_plugins.nix { inherit pkgs; };

        extraLuaConfig = lua [
          ./_options.lua
          ./_keymaps.lua
          ./_plugins.lua
          ./_lsp.lua
          ./_theme.lua     # last, so it wins
        ];
      };
    };
}
