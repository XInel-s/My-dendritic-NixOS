local o = vim.opt

-- 2-space tabs
o.expandtab = true
o.tabstop = 2
o.softtabstop = 2
o.shiftwidth = 2
o.smartindent = true

o.number = true
o.relativenumber = true
o.ignorecase = true
o.smartcase = true
o.mouse = "a"
o.clipboard = "unnamedplus"
o.scrolloff = 8
o.undofile = true
o.signcolumn = "yes"
o.cursorline = true
o.splitright = true
o.splitbelow = true

-- terminal colors: no hex, nvim uses your terminal's 16-color palette
o.termguicolors = false

-- treesitter highlighting (works with the Neovim core API)
vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
