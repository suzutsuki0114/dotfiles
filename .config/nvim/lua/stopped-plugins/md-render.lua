return {
    {
        "delphinus/md-render.nvim",
        version = "*",
        event = { "BufReadPost", "BufAdd", "BufNewFile" },
        dependencies = {
        },
        keys = {
            { "<leader>mp", "<Plug>(md-render-preview)",     desc = "Markdown preview (toggle)" },
            { "<leader>mt", "<Plug>(md-render-preview-tab)", desc = "Markdown preview in tab (toggle)" },
            { "<leader>md", "<Plug>(md-render-demo)",        desc = "Markdown render demo" },
        },

    },
    {
        "delphinus/budoux.lua",
        version = "*",
        lazy = true,
    }, -- optional: CJK phrase-level line breaking
}
