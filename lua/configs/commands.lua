vim.cmd [[ set autoread ]]
vim.cmd [[ colorscheme nord]]
vim.cmd [[ :hi winseparator guifg=#242933 ]]
vim.cmd [[ highlight lspfloatwinborder guifg=#242933 ]]
vim.cmd [[ au BufNewFile,BufRead *.v set filetype=v ]]
vim.cmd [[ highlight CopilotSuggestion guifg=#555555 ctermfg=8 ]]
vim.cmd([[
  highlight StatusLine guibg=none
  highlight StatusLineNC guibg=none
]])
-- vim.cmd [[ Screenkey ]]

vim.api.nvim_set_hl(0, "CmpDocumentation", { bg = "#242933" })
vim.api.nvim_set_hl(0, "floatborder", { fg = "#242933" })
vim.api.nvim_set_hl(0, "fzfluaborder", { fg = "#242933", bg = "none" })
vim.api.nvim_set_hl(0, "fzfluapreviewborder", { fg = "#242933", bg = "none" })
vim.api.nvim_set_hl(0, "fzfluanormal", { bg = "#242933" })
