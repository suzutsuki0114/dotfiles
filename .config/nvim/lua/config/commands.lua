local create = vim.api.nvim_create_user_command

create(
    "Wsudo",
    function()
        vim.cmd("w !sudo tee % > /dev/null")
    end,
    { desc = "Save file with sudo" }
)
vim.cmd("cnoreabbrev <expr> wsudo (getcmdtype() == ':' && getcmdline() ==# 'wsudo') ? 'Wsudo' : 'wsudo'")
