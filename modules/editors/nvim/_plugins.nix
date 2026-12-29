{ pkgs }:
with pkgs.vimPlugins; [
  plenary-nvim
  telescope-nvim     # file finder
  nvim-tree-lua      # explorer
  nvim-treesitter.withAllGrammars
  nvim-lspconfig
  gitsigns-nvim
]
