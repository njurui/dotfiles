return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
        require("catppuccin").setup({
            flavour = "mocha",
            kitty = false,
            transparent_background = true,
            float = {
                transparent = true,
                solid = true,
            },
            auto_integrations = false,
            integrations = {
                aerial = true,
                cmp = true, -- mini.completion uses this for LSP kind icons.
                fidget = true,
                fzf = true,
                gitsigns = true,
                mason = true,
                mini = { enabled = true },
                navic = { enabled = true },
                nvim_surround = true,
                nvimtree = true,
                treesitter_context = true,
                which_key = true,
            },
            color_overrides = {
                mocha = {
                    rosewater = "#F0C06A",
                    flamingo = "#FFC1C6",
                    pink = "#D9B0FF",
                    mauve = "#E39AF2",
                    red = "#FF6E78",
                    maroon = "#F28B97",
                    peach = "#FE8F40",
                    yellow = "#E7C547",
                    green = "#B3EA54",
                    teal = "#95E5CB",
                    sky = "#6FDFFF",
                    sapphire = "#2C6DA0",
                    blue = "#90C4FA",
                    lavender = "#B7E2F8",

                    text = "#dddddd",

                    subtext1 = "#bbbbbb",
                    subtext0 = "#aaaaaa",

                    overlay2 = "#888888",
                    overlay1 = "#888888",
                    overlay0 = "#777777",

                    surface2 = "#666666",
                    surface1 = "#555555",
                    surface0 = "#444444",

                    base = "#202020",
                    mantle = "#222222",
                    crust = "#333333",
                },
            },
            lsp_styles = {
                underlines = {
                    errors = { "undercurl" },
                    warnings = { "undercurl" },
                    information = { "undercurl" },
                    hints = { "undercurl" },
                    ok = { "undercurl" },
                },
            },
            custom_highlights = {
                -- Matches transparent_background_colors in kitty.conf.
                CursorLine = { bg = "#212121" },
                ColorColumn = { link = "CursorLine" },
                CursorLineNr = { link = "CursorLine" },

                MiniStatuslineFilename = { bg = "NONE", update = true },
                MiniStatuslineDevinfo = { bg = "NONE", update = true },
                MiniStatuslineFileinfo = { bg = "NONE", update = true },
                NavicText = { link = "Normal" },
                NavicSeparator = { fg = "#6c6c6c" },

                MiniCompletionActiveParameter = { link = "Visual" },
                NvimTreeDiagnosticErrorFileHL = { link = "DiagnosticError" },
                NvimTreeDiagnosticWarnFileHL = { link = "DiagnosticWarn" },
                NvimTreeDiagnosticInfoFileHL = { link = "DiagnosticInfo" },
                NvimTreeDiagnosticHintFileHL = { link = "DiagnosticHint" },
            },
        })

        vim.cmd.colorscheme("catppuccin-nvim")
    end,
}
