-- Leader key (must be set before lazy.nvim)
vim.g.mapleader = ","

-- ====================
-- 基本設定
-- ====================
vim.opt.laststatus = 2
vim.opt.ambiwidth = "double"

-- インデント: 2スペース
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.encoding = "utf-8"
vim.opt.showcmd = true
vim.opt.wildmenu = true

-- 行番号・相対行番号
vim.opt.number = true
vim.opt.relativenumber = true

-- 検索
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true

-- backspace
vim.opt.backspace = { "indent", "eol", "start" }

-- クリップボード連携
vim.opt.clipboard = "unnamed"

-- ====================
-- キーマップ
-- ====================
-- insertモードから抜ける
vim.keymap.set("i", "jj", "<ESC>", { silent = true })

-- ====================
-- lazy.nvim セットアップ
-- ====================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins")

-- ====================
-- カラースキーム (lazy.nvim読み込み後)
-- ====================
vim.cmd([[
  autocmd ColorScheme * highlight Comment ctermfg=50 guifg=#008800
  autocmd ColorScheme * highlight Delimiter ctermfg=144 guifg=#008800
]])

vim.cmd.colorscheme("molokai")

-- 背景透過
vim.cmd([[
  highlight Normal ctermbg=none guibg=none
  highlight NonText ctermbg=none guibg=none
  highlight LineNr ctermbg=none guibg=none
  highlight Folded ctermbg=none guibg=none
  highlight EndOfBuffer ctermbg=none guibg=none
]])
