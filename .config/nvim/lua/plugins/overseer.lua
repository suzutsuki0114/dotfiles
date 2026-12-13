return {
    'stevearc/overseer.nvim',
    keys = {
        { "<space>r", "<CMD>OverseerRun<CR>" },
        { "<space>R", "<CMD>OverseerToggle<CR>" },
    },
    cmd = {
        "OverseerClose",
        "OverseerOpen",
        "OverseerRun",
        "OverseerShell",
        "OverseerTaskAction",
        "OverseerToggle",
    },
    config = function()
        require('overseer').setup({
            templates = {
                "builtin",
                "c.gcc-debug-build",
                "cpp.gpp-debug-build",
                "latex.latex-build",
            },
        })
    end,
}
