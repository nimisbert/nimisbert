-- Enable line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Enable undo after exiting a file, set to false
vim.opt.undofile = false

-- Improves window-splitting behavior
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Leader key is spacebar
vim.g.mapleader = " "

-- Tabs is 8 spaces
vim.opt.expandtab= true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 0

-- Package manager
-- Visit the project page for the latest installation instructions
-- https://github.com/folke/lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- Boilerplate for next steps.
    -- From now on, all code examples will go to this section.
    -- {
    --     "https://gitprovider.com/exampleuser/myplugin",
    -- },
    -- Fuzzy finder
    {
        "https://github.com/junegunn/fzf.vim",
        dependencies = {
            "https://github.com/junegunn/fzf",
        },
        keys = {
            { "<Leader><Leader>", "<Cmd>Files<CR>", desc = "Find files" },
            { "<Leader>,", "<Cmd>Buffers<CR>", desc = "Find buffers" },
            { "<Leader>/", "<Cmd>Rg<CR>", desc = "Search project" },
        },
    },
    -- File manager
    {
        "https://github.com/stevearc/oil.nvim",
        config = function()
            require("oil").setup()
        end,
        keys = {
            { "<Leader>-", "<Cmd>Oil<CR>", desc = "Browse files from here" },
        },
    },
})

require('colorscheme')
