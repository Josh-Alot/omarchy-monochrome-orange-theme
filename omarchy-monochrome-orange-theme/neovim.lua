return {
    {
        "bjarneo/aether.nvim",
        branch = "v2",
        name = "aether",
        priority = 1000,
        opts = {
            transparent = false,
            colors = {
                -- Background colors
                bg = "#121212",
                bg_dark = "#121212",
                bg_highlight = "#8a8a8d",

                -- Foreground colors
                -- fg: Object properties, builtin types, builtin variables, member access, default text
                fg = "#ffffff",
                -- fg_dark: Inactive elements, statusline, secondary text
                fg_dark = "#bebebe",
                -- comment: Line highlight, gutter elements, disabled states
                comment = "#8a8a8d",

                -- Accent colors
                -- red: Errors, diagnostics, tags, deletions, breakpoints
                red = "#D35F5F",
                -- orange: Constants, numbers, current line number, git modifications
                orange = "#B91C1C",
                -- yellow: Types, classes, constructors, warnings, numbers, booleans
                yellow = "#b91c1c",
                -- green: Comments, strings, success states, git additions
                green = "#FFC107",
                -- cyan: Parameters, regex, preprocessor, hints, properties
                cyan = "#bebebe",
                -- blue: Functions, keywords, directories, links, info diagnostics
                blue = "#a4a4a4",
                -- purple: Storage keywords, special keywords, identifiers, namespaces
                purple = "#D35F5F",
                -- magenta: Function declarations, exception handling, tags
                magenta = "#B91C1C",
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
