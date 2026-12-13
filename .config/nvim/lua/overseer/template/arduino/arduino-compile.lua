---@type overseer.TemplateDefinition
return {
    name = "Arduino compile with arduino-cli",
    builder = function()
        ---@type overseer.TaskDefinition
        return {
            cmd = { "arduino-cli" },
            args = { "compile" },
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
        filetype = { "arduino" },
    },
}
