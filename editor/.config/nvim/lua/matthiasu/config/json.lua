local function format_json_file()
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local formatted = vim.fn.systemlist({ "jq", "." }, lines)
    if vim.v.shell_error ~= 0 then
        vim.notify("JSON formatting failed:\n" .. table.concat(formatted, "\n"), vim.log.levels.ERROR)
        return
    end
    vim.api.nvim_buf_set_lines(0, 0, -1, false, formatted)
end

vim.api.nvim_create_user_command('JsonFormat', format_json_file, { desc = "Format JSON file" })
vim.keymap.set("n", "<leader>jf", format_json_file, { desc = "Format JSON file" })
