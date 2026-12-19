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
    'json',
}

vim.api.nvim_create_autocmd('FileType', {
    callback = function(ev)
        vim.schedule(function()
            if vim.api.nvim_buf_is_valid(ev.buf) then
                pcall(vim.treesitter.start, ev.buf)
            end
        end)
    end,
})
