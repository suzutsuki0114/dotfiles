return {
    "lervag/vimtex",
    lazy = false,     -- we don't want to lazy load VimTeX
    -- tag = "v2.15", -- uncomment to pin to a specific release
    init = function()
        vim.cmd([[
        let g:vimtex_view_general_viewer = 'zathura'
        " let g:vimtex_view_general_options = '--unique file:@pdf\#src:@line@tex'

        function! Callback(msg)
        " Use a regex match on the compiler output to get automatic VimtexErrors
        " functionality. The below conditional must likely be changed to be
        " useful, of course!
        if a:msg =~# 'error'
        call vimtex#compiler#callback(!vimtex#qf#inquire(b:vimtex.tex))
        endif
        endfunction

        let g:vimtex_compiler_method = 'generic'
        let g:vimtex_compiler_generic = {
        \ 'command' : 'llmk',
        \ 'hooks': [function('Callback')],
        \}
        ]])
    end
}
