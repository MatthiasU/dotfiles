require('nvim-treesitter').install
{
    'rust',
    'cpp',
    'python',
    'starlark',
    'markdown',
    'cmake',
    'yaml',
    'bash',
    'lua',
}

vim.api.nvim_create_autocmd('FileType', {
    pattern = '*',
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
