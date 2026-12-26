vim.pack.add { "https://github.com/andymass/vim-matchup" }

vim.g.matchup_treesitter_stopline = 500
vim.g.matchup_treesitter_disable_virtual_text = 1
vim.g.matchup_matchparen_offscreen = {}

vim.g.matchup_matchparen_deferred = 1
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    pcall(vim.api.nvim_clear_autocmds, { group = "matchup_matchparen", event = { "InsertEnter", "InsertLeave" } })
  end,
})
