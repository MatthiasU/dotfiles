local function get_bazel_target_under_cursor()
    local line = vim.api.nvim_get_current_line()
    local column = vim.api.nvim_win_get_cursor(0)[2]
    local target_name = ""
    local offset = 0

    -- Bazel labels include colons even when Neovim's filename characters do not.
    while offset <= #line do
        local match = vim.fn.matchstrpos(line, [[\%(\f\|:\)\+]], offset)
        if match[2] == -1 then break end
        if match[2] <= column and column < match[3] then
            target_name = match[1]:gsub("[\"']", "")
            break
        end
        offset = match[3]
    end

    if target_name == "" then
        vim.notify("No target found under cursor", vim.log.levels.WARN)
        return nil
    end

    if target_name:match("^//") then
        return target_name
    end

    target_name = target_name:gsub("^:", "")

    local current_file = vim.api.nvim_buf_get_name(0)
    if current_file == "" then return nil end

    local build_file = vim.fs.find({ "BUILD", "BUILD.bazel" }, { upward = true, path = current_file })[1]
    local workspace_root = vim.fs.root(current_file, { "WORKSPACE", "WORKSPACE.bazel", "MODULE.bazel" })

    if not build_file or not workspace_root then
        vim.notify("Not inside a valid Bazel workspace or package", vim.log.levels.ERROR)
        return nil
    end

    local package_dir = vim.fs.dirname(build_file)
    local relative_pkg = vim.fs.relpath(workspace_root, package_dir) or ""
    if relative_pkg == "." then relative_pkg = "" end

    return "//" .. relative_pkg .. ":" .. target_name
end

local function copy_bazel_target_under_cursor()
    local target = get_bazel_target_under_cursor()
    if target then
        vim.fn.setreg("+", target)
        vim.notify("Copied Bazel target: " .. target, vim.log.levels.INFO)
    end
end

local function bazel_format_file()
    vim.cmd("!buildifier %")
end

vim.api.nvim_create_user_command("BazelCopyTarget", copy_bazel_target_under_cursor,
    { desc = "Copy Bazel target under cursor" })


vim.api.nvim_create_user_command("BazelFormat", bazel_format_file,
    { desc = "Copy Bazel target under cursor" })


vim.keymap.set("n", "<leader>by", copy_bazel_target_under_cursor, { desc = "Copy Bazel target under cursor" })
vim.keymap.set("n", "<leader>bf", bazel_format_file, { desc = "Format Bazel file" })
