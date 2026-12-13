return {
    'petertriho/nvim-scrollbar',
    -- event = "UIEnter",
    event = { "BufReadPost", "BufAdd", "BufNewFile" },
    config = function ()
        require("scrollbar").setup({
            set_highlights = true,
            exclude = {
                buftypes = { "terminal" },
                filetypes = {
                    "blink-cmp-menu",
                    "dropbar_menu",
                    "dropbar_menu_fzf",
                    "DressingInput",
                    "cmp_docs",
                    "cmp_menu",
                    "noice",
                    "prompt",
                    "snacks_picker_input",
                    "TelescopePrompt",
                },
                unfocusable = true,
                when = false,
            },
            providers = {
                cursor = true,
                diagnostic = true,
                search = true,
                marks = true,
                gitsigns = true,
                mini_diff = false,
                signify = false,
                vgit = false,
                ale = false,
                coc = false,
                qflist = false,
                loclist = false,
                jumplist = false,
                changelist = false,
                treesitter = { minimap = true, }, -- the minimap only
                lsp_semantic_tokens = false,
            },
            marks = {
                Cursor = { text = { "•" }, priority = 0, highlight = "Normal" },
                Mark = { text = {}, priority = 1, highlight = "Special" },
                Search = { text = { "-", "=" }, priority = 1, highlight = "Search" },
                Error = { text = { "-", "=" }, priority = 2, highlight = "DiagnosticVirtualTextError" },
                Warn = { text = { "-", "=" }, priority = 3, highlight = "DiagnosticVirtualTextWarn" },
                Info = { text = { "-", "=" }, priority = 4, highlight = "DiagnosticVirtualTextInfo" },
                Hint = { text = { "-", "=" }, priority = 5, highlight = "DiagnosticVirtualTextHint" },
                Misc = { text = { "-", "=" }, priority = 6, highlight = "Normal" },
                GitAdd = { text = { "┃" }, priority = 7, highlight = "GitSignsAdd" },
                GitChange = { text = { "┃" }, priority = 7, highlight = "GitSignsChange" },
                GitDelete = { text = { "▁" }, priority = 7, highlight = "GitSignsDelete" },
                MiniDiffAdd = { text = { "▒" }, priority = 7, highlight = "MiniDiffSignAdd" },
                MiniDiffChange = { text = { "▒" }, priority = 7, highlight = "MiniDiffSignChange" },
                MiniDiffDelete = { text = { "▒" }, priority = 7, highlight = "MiniDiffSignDelete" },
                SignifyAdd = { text = { "┃" }, priority = 7, highlight = "SignifySignAdd" },
                SignifyChange = { text = { "┃" }, priority = 7, highlight = "SignifySignChange" },
                SignifyDelete = { text = { "▁" }, priority = 7, highlight = "SignifySignDelete" },
                VGitAdd = { text = { "┃" }, priority = 7, highlight = "GitSignsAdd" },
                VGitChange = { text = { "┃" }, priority = 7, highlight = "GitSignsChange" },
                VGitDelete = { text = { "▁" }, priority = 7, highlight = "GitSignsDelete" },
                Qflist = { text = { "-", "=" }, priority = 6, highlight = "QuickFixLine" },
                Loclist = { text = { "-", "=" }, priority = 6, highlight = "QuickFixLihellone" },
                JumpOlder = { text = { "<" }, priority = 1, highlight = "Special" },
                JumpNewer = { text = { ">" }, priority = 1, highlight = "Special" },
                ChangeOlder = { text = { "«" }, priority = 1, highlight = "Changed" },
                ChangeNewer = { text = { "»" }, priority = 1, highlight = "Changed" },
            },
            scrollbar = {
                -- Global options
                enabled = true,
                show = true,
                visibility = "all", -- "all" or "active"
                autohide = false, -- true, or { delay_ms = 1000 }
                max_lines = false,
                floats = false, -- true, or a table, see Floats
                jump = { -- see Jump and Glance
                    labels = "asdfghjklqwertyuiopzxcvbnm",
                    offset = 0,
                },
                peek = { -- label mode of peek(), see Jump and Glance
                    labels = "asdfghjklqwertyuiopzxcvbnm",
                    offset = 0,
                },
                hover = false, -- true, or { delay_ms = 300 }
                throttle_ms = 16,
                events = { -- see Events
                    "BufEnter", "BufWinEnter",
                    "WinEnter", "TabEnter", "TermEnter", "CmdwinLeave",
                    "CursorMoved", "CursorMovedI",
                    "TextChanged", "TextChangedI", "TextChangedP", "TextChangedT",
                    "WinScrolled", "WinResized", "VimResized",
                    "OptionSet", "ColorScheme",
                    "WinClosed", "BufDelete", "BufWipeout", "TabClosed",
                },

                -- Appearance options
                preset = nil,
                unit = "line", -- "line" or "screenline"
                placement = {
                    relative = "window", -- "window" or "editor"
                    anchor = "NE", -- "NW", "NE", "SW", or "SE"
                    row = 0,
                    col = 0,
                    gutter = "inner", -- "inner", "outer", or "overlap"
                    zindex = 30,
                },
                hide_on_cursor = true, -- true, false, or "row"
                hide_if_all_visible = false,
                mouse = true,
                layout = {
                    direction = "auto", -- "auto", "ltr", or "rtl"
                    columns = {
                        { "track", "thumb", "marks" },
                    },
                },
                track = {
                    highlight = "PmenuSbar",
                    inactive_highlight = nil, -- see Inactive Windows
                },
                thumb = {
                    text = " ",
                    blend = 30,
                    highlight = "PmenuThumb",
                    inactive_highlight = nil,
                    hide_if_all_visible = true,
                },
                overlap = { -- see Overlap
                    reserve = true,
                    show_through = false, -- false, or a blend from 1 to 100
                    marks = "glyph", -- "glyph" or "tint"
                },
                marks = {}, -- overrides of the shared mark types
                window = { -- see Window
                    border = "none",
                    wo = {},
                },

                profiles = nil,
            },
            peek = { -- see Jump and Glance
                frame = "scrollbar", -- "scrollbar", "cursor", "center", or a function
                window = {},
            },
            glance = { -- see Jump and Glance
                picker = "builtin", -- "builtin", "snacks", "telescope", or a function
                entries = "line", -- "line", "mark", or "type"
                builtin = { -- the glance window
                    frame = "cursor", -- "scrollbar", "cursor", "center", or a function
                    list = {
                        width = 0.4,
                        side = "right", -- "right" or "left"
                    },
                    keys = { -- see Jump and Glance
                        list = {
                            jump = "<CR>",
                            focus_preview = "<Tab>",
                            close = { "q", "<Esc>" },
                            -- jump_split, jump_vsplit, next, previous, and quickfix:
                            -- false
                        },
                        -- jump_split, jump_vsplit, next, previous, focus_list, and
                        -- close: false
                        preview = {},
                    },
                    window = {},
                },
            },
            minimap = {
                -- Global options
                enabled = true,
                show = false,
                visibility = "all", -- "all" or "active"
                autohide = false, -- true, or { delay_ms = 1000 }
                max_lines = false,
                floats = false, -- true, or a table, see Floats
                throttle_ms = 50,
                events = { -- see Events
                    "BufEnter", "BufWinEnter", "WinEnter",
                    "CursorMoved", "CursorMovedI",
                    "TextChanged", "TextChangedI", "TextChangedP", "TextChangedT",
                    "WinScrolled", "WinResized", "VimResized",
                    "ColorScheme",
                    "WinClosed", "BufDelete", "BufWipeout",
                },
                backend = "worker", -- "worker" or "sync"
                background_blend = false,

                -- Appearance options
                preset = "vscode", -- a built-in minimap preset name
                -- width = 16,
                -- height = false,
                -- scale = "fixed", -- "fixed", "fit", or lines per dot row
                -- encoding = "braille", -- "braille" or "block"
                -- columns_per_dot = 4,
                -- placement = {
                --     relative = "window", -- "window" or "editor"
                --     anchor = "NE", -- "NW", "NE", "SW", or "SE"
                --     row = 0,
                --     col = 0,
                --     zindex = 30,
                --     stack = "inner", -- "inner", "outer", "above", or "below"
                -- },
                -- blend = 0,
                -- hide_on_cursor = true,
                -- mouse = true,
                -- viewport = true,
                -- marks = {}, -- overrides of the shared mark types
                window = { -- see Window
                    border = "none",
                    wo = {},
                },

                profiles = nil,
            },
        })
    end
}

