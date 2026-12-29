-- needs Neovim 0.11+ (vim.lsp.enable) and nvim-lspconfig for the server configs
vim.lsp.enable({ "clangd", "nil_ls" })

vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local map = function(keys, fn)
      vim.keymap.set("n", keys, fn, { buffer = ev.buf })
    end
    map("gd", vim.lsp.buf.definition)
    map("K", vim.lsp.buf.hover)
    map("<leader>rn", vim.lsp.buf.rename)
    map("<leader>ca", vim.lsp.buf.code_action)
  end,
})
