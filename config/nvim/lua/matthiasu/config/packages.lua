local function gh(repo_name)
    return "https://github.com/" .. repo_name
end

vim.pack.add({
    -- LSP
    gh("neovim/nvim-lspconfig"),
    gh("L3MON4D3/LuaSnip"),
    -- File Management
    gh("stevearc/oil.nvim"),
    gh("ibhagwan/fzf-lua"),
    -- Git
    gh("lewis6991/gitsigns.nvim"),
    gh("tpope/vim-fugitive"),
    -- Color schemes & UI
    gh("rebelot/kanagawa.nvim"),
    gh("nvim-lualine/lualine.nvim"),
    gh("ellisonleao/gruvbox.nvim"),
    gh("nvim-treesitter/nvim-treesitter"),
    -- DAP packages
    gh("nvim-neotest/nvim-nio"),
    gh("mfussenegger/nvim-dap"),
    gh("rcarriga/nvim-dap-ui"),
})

vim.cmd.packadd('nvim.undotree')
vim.cmd.packadd('nvim.difftool')
vim.cmd.packadd('cfilter')
