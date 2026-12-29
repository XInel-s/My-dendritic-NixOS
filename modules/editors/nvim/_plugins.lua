-- netrw off, nvim-tree takes over
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("nvim-tree").setup({
  view = { width = 30 },
  filters = { dotfiles = false },
  git = { enable = true },
  renderer = {
    indent_markers = { enable = true },
    icons = {
      -- no icon fonts needed (Terminus has no Nerd glyphs)
      show = { file = false, folder = false, folder_arrow = true, git = false },
      glyphs = {
        folder = { arrow_closed = ">", arrow_open = "v" },
      },
    },
  },
})

require("telescope").setup({
  defaults = {
    layout_strategy = "horizontal",
    sorting_strategy = "ascending",
    layout_config = { prompt_position = "top" },
  },
})

require("gitsigns").setup()
