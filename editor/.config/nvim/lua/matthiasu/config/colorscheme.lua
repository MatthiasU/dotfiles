require('kanagawa').setup({
    undercurl = true, -- enable undercurls
    commentStyle = { italic = true },
    functionStyle = {},
    keywordStyle = { italic = true },
    statementStyle = { bold = true },
    typeStyle = {},
    transparent = false,   -- do not set background color
    dimInactive = false,   -- dim inactive window `:h hl-NormalNC`
    terminalColors = true, -- define vim.g.terminal_color_{0,17}
    theme = "wave",        -- Load "wave" theme
    background = {         -- map the value of 'background' option to a theme
        dark = "wave",     -- try "dragon" !
        light = "lotus"
    },
    colors = {
        theme = {
            all = {
                ui = {
                    bg_gutter = "none"
                }
            }
        }
    },
    overrides = function(colors)
        local theme = colors.theme
        local palette = colors.palette
        return {
            Pmenu                          = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },
            PmenuSel                       = { fg = "NONE", bg = theme.ui.bg_p2 },
            PmenuKind                      = { fg = theme.syn.identifier, bg = theme.ui.bg_p1 },
            PmenuKindSel                   = { fg = theme.syn.identifier, bg = theme.ui.bg_p2 },
            PmenuExtra                     = { fg = theme.ui.shade1, bg = theme.ui.bg_p1 },
            PmenuExtraSel                  = { fg = theme.ui.shade1, bg = theme.ui.bg_p2 },
            PmenuSbar                      = { bg = theme.ui.bg_m1 },
            PmenuThumb                     = { bg = theme.ui.bg_p2 },

            NormalFloat                    = { fg = theme.ui.fg, bg = theme.ui.bg_p1 },
            FloatBorder                    = { fg = theme.ui.bg_p2, bg = theme.ui.bg_p1 },
            FloatTitle                     = { fg = theme.ui.special, bg = theme.ui.bg_p1, bold = true },

            -- Standard Treesitter Markdown Headings
            ["@markup.heading.1.markdown"] = { fg = palette.peachRed, bg = palette.winterRed, bold = true },
            ["@markup.heading.2.markdown"] = { fg = palette.carpYellow, bg = palette.winterYellow, bold = true },
            ["@markup.heading.3.markdown"] = { fg = palette.springGreen, bg = palette.winterGreen, bold = true },
            ["@markup.heading.4.markdown"] = { fg = palette.crystalBlue, bg = palette.winterBlue, bold = true },
            ["@markup.heading.5.markdown"] = { fg = palette.oniViolet, bg = "#2A2438", bold = true },
            ["@markup.heading.6.markdown"] = { fg = palette.springViolet1, bg = palette.sumiInk4, bold = true },
        }
    end,
})

vim.cmd.colorscheme('kanagawa')
