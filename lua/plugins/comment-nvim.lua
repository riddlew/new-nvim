vim.cmd.packadd("comment.nvim")

require('Comment').setup()
require('Comment.ft')({
	'javascriptreact',
	'typescriptreact',
}, {
	'// %s',
	'{/* %s */}',
})
