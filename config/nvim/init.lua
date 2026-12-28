
-- Plugin Installation
vim.pack.add({
    'https://github.com/rebelot/kanagawa.nvim',           -- Cool colorscheme
    'https://github.com/rose-pine/neovim',                -- Other cool color scheme
    'https://github.com/folke/flash.nvim',                -- Helix-style word jump motions
    'https://github.com/folke/which-key.nvim',            -- Key mapping reference tool
    'https://github.com/folke/snacks.nvim',               -- A bunch of utilities
    'https://github.com/dgagn/diagflow.nvim',             -- Helix-style diagnostics
    'https://github.com/sindrets/diffview.nvim',          -- Tabbed diff view
    'https://github.com/nvim-treesitter/nvim-treesitter', -- Treesitter
    'https://github.com/neovim/nvim-lspconfig',           -- Sane LSP defaults
    'https://github.com/mason-org/mason.nvim.git',        -- LSP installation utility
    'https://github.com/chomosuke/typst-preview.nvim.git',-- LSP installation utility
    'https://github.com/hrsh7th/nvim-cmp',                -- LSP autocompletion
    'https://github.com/vhda/verilog_systemverilog.vim',  -- Systemverilog support
}, { load = true })

local _ = require("utils")
local _ = require("lsp")

local flash = require("flash")
local diagflow = require("diagflow")
local diffview = require("diffview")
local treesitter = require("nvim-treesitter")
local mason = require("mason")
local snacks = require("snacks")
local whichkey = require("which-key")
local cmp = require("cmp")

----------------------------------------------------------------------
-- Generic
----------------------------------------------------------------------

vim.cmd[[colorscheme rose-pine]]
vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 8
vim.opt.colorcolumn = "100"
vim.opt.guicursor = "a:block"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.runtimepath:prepend("/home/kuehn348/opt/share/nvim/runtime")
vim.o.exrc = true

vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  pattern = vim.fn.expand("$HOME") .. "/.sshfs/*",
  callback = function()
    vim.opt_local.backupcopy = "yes" -- Write in-place so remote +x permissions are never stripped
    vim.opt_local.swapfile = false   -- Required for --vfs-cache-mode off
    vim.opt_local.writebackup = false
  end,
})

----------------------------------------------------------------------
-- Generic
----------------------------------------------------------------------

vim.bo.errorformat = table.concat({
  "%E%*[^:]: %f|%l col %c| %m", -- Verilator errors
  "%W%*[^:]: %f|%l col %c| %m", -- Verilator warnings
  "%-G%.%#",                    -- ignore other output, such as continuation/note lines
}, ",")

----------------------------------------------------------------------
-- Plugins
----------------------------------------------------------------------

flash.setup({})
diffview.setup({})
diagflow.setup({})
treesitter.setup({})
mason.setup({})

snacks.setup({
    bigfile = { enabled = true },
    gh = { enabled = true },
    git = { enabled = true },
    indent = { enabled = true, scope = { enabled = false } },
    picker = {
        enabled = true,
        win = { input = { keys = { ["<Esc>"] = { "close", mode = "i" } }}},
        sources = {
            files = { exclude = { "build", "lib" } },
            grep = { args = {"--glob", "!build/**", "--glob", "!lib/**", } },
        },
    },
    scope = { enabled = true },
    statuscolumn = { enabled = true },
    rename = { enabled = true },
    words = { enabled = true },
})

-- vim.g.verilog_syntax_custom_uvm = 1
-- vim.g.verilog_syntax_custom = { "uvm" }
-- local sv_plugin = vim.fn.stdpath("data") .. "/site/pack/core/opt/verilog_systemverilog.vim"
vim.filetype.add({
  extension = {
    v = "verilog_systemverilog",
    vh = "verilog_systemverilog",
    sv = "verilog_systemverilog",
    svh = "verilog_systemverilog",
  },
})
vim.g.verilog_indent_match_uvm = 1
-- vim.opt.runtimepath:prepend(sv_plugin)

----------------------------------------------------------------------
-- Keybinds
----------------------------------------------------------------------

local _ = require("keymap")
whichkey.setup({preset="helix", icons={mappings=false}})
whichkey.add({
    {'<leader>', name = 'Space', group = 'Space'},
    {'<leader>w', proxy = '<c-w>', group = 'Window'},
    {'<leader>g', name = 'Git', group = 'Git'},
    {'<leader>s', name = 'Search', group = 'Search'},
    {'<leader>p', name = 'Search', group = 'Search'},
    {'<leader>b', name = 'Buffers', group = 'Buffers'},
    {'<leader>u', name = 'Etc', group = 'Etc'},
    {'g', name = 'Goto', group = 'Goto'},
    {'z<CR>', hidden = true},
})

