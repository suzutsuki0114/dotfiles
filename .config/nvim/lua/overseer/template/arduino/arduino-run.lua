---@type overseer.TemplateDefinition
return {
    name = "Arduino run with arduino-cli",
    builder = function()
        ---@type overseer.TaskDefinition
        return {
            cmd = { "sh" },
            args = { "-c", "arduino-cli compile && arduino-cli upload" },
            components = {
                "default",
            },
        }
    end,
    priority = 1,
    condition = {
        filetype = { "arduino" },
    },
}

