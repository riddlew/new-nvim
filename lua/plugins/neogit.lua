vim.cmd.packadd("neogit")

require('neogit').setup({
	integrations = {
		diffview = true,
		snacks = true,
	}
})


