---@type overseer.TemplateDefinition
return {
    name = "LaTeX build with llmk",
    builder = function()
        local file = vim.fn.expand("%:p")
        ---@type overseer.TaskDefinition
        return {
            cmd = { "llmk" },
            -- デバッグフラグ-g、最適化無効-O0
            args = { file },
            components = {
                -- { "on_output_quickfix", open_on_exit = "failure" },
                -- 通知しない
                -- { "on_complete_notify", statuses = {} },
                "default",
            },
        }
    end,
    priority = 1,
    condition = {
        filetype = { "tex" },
    },
}
