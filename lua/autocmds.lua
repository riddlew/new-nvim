vim.cmd [[autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o]]

vim.cmd [[
augroup startify
    autocmd!
    autocmd FileType startify setlocal nospell
augroup END
]]

vim.cmd [[
augroup python-fix
    autocmd!
    "autocmd Filetype python setlocal noexpandtab tabstop=4 softtabstop=4 shiftwidth=4
    autocmd Filetype python setlocal expandtab tabstop=4 softtabstop=4 shiftwidth=4
augroup END
]]

-- Set typescript and tsx filetypes.
vim.cmd [[
augroup typescriptsettings
    autocmd!
    autocmd BufNewFile,BufRead *.js set filetype=javascript
    autocmd BufNewFile,BufRead *.jsx set filetype=javascriptreact
    autocmd BufNewFile,BufRead *.tsx set filetype=typescriptreact
    autocmd BufNewFile,BufRead *.ts set filetype=typescript
augroup END
]]

-- Disable line number in terminal buffers
vim.cmd[[
autocmd TermOpen * :set nonumber norelativenumber
]]

-- Disable indent_blankline when in diff
vim.cmd[[
if &diff
	let g:indent_blankline_enabled = v:false
endif
]]
