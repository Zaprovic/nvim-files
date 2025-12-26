vim.g.mapleader = " "
vim.g.omni_sql_no_default_maps = 1
vim.scriptencoding = "utf-8"
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

vim.opt.number = true

vim.opt.title = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.hlsearch = true
vim.opt.backup = false
vim.opt.showcmd = true
vim.opt.cmdheight = 0
vim.opt.laststatus = 0
vim.opt.expandtab = true
vim.opt.scrolloff = 10
vim.opt.inccommand = "split"
vim.opt.ignorecase = true
vim.opt.smarttab = true
vim.opt.breakindent = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.wrap = false
vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.path:append({ "**" })
vim.opt.wildignore:append({ "*/node_modules/*" })
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.splitkeep = "cursor"
vim.opt.scrolloff = 8
-- vim.opt.foldmethod = "expr"
-- vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
-- vim.opt.mouse = ""
--
-- -- Enable Treesitter folding for HTML
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "html" },
  callback = function()
    vim.opt_local.foldmethod = "expr"
    vim.opt_local.foldexpr = "nvim_treesitter#foldexpr()"
    vim.opt_local.foldenable = true
    vim.opt_local.foldlevel = 1
  end,
})

-- Add asterisks in block comments
vim.opt.formatoptions:append({ "r" })

-- vim.api.nvim_create_autocmd("ColorScheme", {
--   pattern = "sainnhe/sonokai",
--   -- group = ...,
--   callback = function()
--     vim.api.nvim_set_hl(0, "CopilotSuggestion", {
--       fg = "#555555",
--       ctermfg = 8,
--       force = true,
--     })
--   end,
-- })

-- Get the current buffer name
function SearchReplace()
  local search_termi = vim.fn.input("Search for: ")
  local replace_term = vim.fn.input("Replace with: ")
  local search_cmd = string.format("%%s/%s/%s/gc", search_termi, replace_term)
  vim.cmd(search_cmd)
  vim.cmd("nohlsearch")
end

vim.api.nvim_set_keymap("n", "<leader>r", ":lua SearchReplace()<CR>", { noremap = true, silent = true })

-- disable spell checking by default
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "*" },
  callback = function()
    vim.opt_local.spell = false
  end,
})

vim.treesitter.language.register("sql", "mysql")
