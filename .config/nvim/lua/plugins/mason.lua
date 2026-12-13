return {
    {
        "williamboman/mason.nvim",
        -- version = "1.11.0",
        -- event = { "BufReadPre", "BufEnter" },
        event = { "BufReadPost", "BufAdd", "BufNewFile" },
        cmd = {
            "Mason",
            "MasonInstall",
            "MasonUninstall",
            "MasonUninstallAll",
            "MasonLog",
        },
        -- event = "VeryLazy",
        -- event = "VimEnter",
        config = function ()
            -- アイコン設定
            vim.diagnostic.config({
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = '',
                        [vim.diagnostic.severity.WARN] = '',
                        [vim.diagnostic.severity.INFO] = '',
                        [vim.diagnostic.severity.HINT] = '󰌵',
                    },
                }
            })

            -- LSPサーバアタッチ時の処理
            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(ctx)
                    local set = vim.keymap.set
                    set("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", { buffer = true })
                    set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { buffer = true })
                    set("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>", { buffer = true })
                    set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", { buffer = true })
                    -- set("n", "<C-k>", "<cmd>lua vim.lsp.buf.signature_help()<CR>", { buffer = true })
                    set("n", "<space>wa", "<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>", { buffer = true })
                    set("n", "<space>wr", "<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>", { buffer = true })
                    set("n", "<space>wl", "<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>", { buffer = true })
                    set("n", "<space>D", "<cmd>lua vim.lsp.buf.type_definition()<CR>", { buffer = true })
                    -- set("n", "<space>rn", "<cmd>lua vim.lsp.buf.rename()<CR>", { buffer = true })
                    set("n", "<space>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>", { buffer = true })
                    set("n", "gr", "<cmd>lua vim.lsp.buf.references()<CR>", { buffer = true })
                    set("n", "<space>e", "<cmd>lua vim.lsp.diagnostic.show_line_diagnostics()<CR>", { buffer = true })
                    set("n", "[d", "<cmd>lua vim.lsp.diagnostic.goto_prev()<CR>", { buffer = true })
                    set("n", "]d", "<cmd>lua vim.lsp.diagnostic.goto_next()<CR>", { buffer = true })
                    set("n", "<space>q", "<cmd>lua vim.lsp.diagnostic.set_loclist()<CR>", { buffer = true })
                    set("n", "<space>f", "<cmd>lua vim.lsp.buf.formatting()<CR>", { buffer = true })
                end,
            })

            -- プラグインの設定
            require("mason").setup()
            require("mason-lspconfig").setup {}
            -- local capabilities = require("cmp_nvim_lsp").default_capabilities()
            -- require("mason-lspconfig").setup_handlers({
            --     function(server_name)
            --         require("lspconfig")[server_name].setup({
            --             capabilities = capabilities,
            --         })
            --     end,
            -- })

            pcall(function() vim.cmd("lsp restart") end)
        end
    },
    {
        "williamboman/mason-lspconfig.nvim",
        -- version = "1.32.0",
        lazy = true,
        -- event = "VimEnter",
    },
    {
        "neovim/nvim-lspconfig",
        -- event = { "BufReadPre", "BufEnter" },
        -- event = "VimEnter",
        -- event = "VeryLazy",
        event = { "BufReadPost", "BufAdd", "BufNewFile" },
        config = function ()
            local lspconfig = require('lspconfig')
            local configs = require('lspconfig.configs')

            -- 1. MoZukuの定義を追加
            if not configs.mozuku then
                configs.mozuku = {
                    default_config = {
                        cmd = { 'mozuku-lsp' }, -- 実行ファイル名
                        root_dir = lspconfig.util.root_pattern('.git', '.'), -- プロジェクトルートの判定
                        filetypes = {
                            -- MoZukuを有効にしたいファイルタイプを列挙
                            'markdown',
                            'text',
                            'gitcommit',
                            -- 'c',
                            -- 'cpp',
                            -- 'lua',
                            -- 'python',
                            -- 'javascript',
                            -- 'typescript',
                            -- 'tsx',
                            -- 'rust',
                            'html',
                            'tex'
                            -- 必要に応じて追加してください
                        },
                        single_file_support = true,
                    },
                }
            end

            -- 2. MoZukuをセットアップ
            lspconfig.mozuku.setup({
                cmd_env = {
                    MOZUKU_DEBUG = "1",
                },
                capabilities = require('cmp_nvim_lsp').default_capabilities(
                    vim.lsp.protocol.make_client_capabilities()
                ),
            })

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" }
                        }
                    }
                }
            })

            local capabilities = vim.lsp.protocol.make_client_capabilities()
            if capabilities.textDocument then
                -- arduino-language-server の panic (not implemented) を防ぐためシンボル取得を無効化
                capabilities.textDocument.documentSymbol = nil
            end

            vim.lsp.config("arduino_language_server", {
                cmd = {
                    'arduino-language-server',
                    '-cli', '/usr/bin/arduino-cli',
                    '-clangd', '/usr/lib/llvm19/bin/clangd',
                    '-cli-config', vim.fn.expand('~/.arduino15/arduino-cli.yaml'),
                }
            })
        end
    },
}
