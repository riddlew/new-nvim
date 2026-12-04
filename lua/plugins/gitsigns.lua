vim.cmd.packadd("gitsigns.nvim")

require('gitsigns').setup({
	word_diff = true,
	on_attach = function(bufnr)
		local gitsigns = require('gitsigns')
		local map = function(m, lhs, rhs, opts)
			opts = opts or {}
			opts.buffer = bufnr
			vim.keymap.set(m, lhs, rhs, opts)
		end

		map('n', ']h', function()
			if vim.wo.diff then
				vim.cmd.normal({']h', bang = true})
			else
				gitsigns.nav_hunk('next')
			end
		end)

		map('n', '[h', function()
			if vim.wo.diff then
				vim.cmd.normal({'[h', bang = true})
			else
				gitsigns.nav_hunk('prev')
			end
		end)

		map({'n', 'v'}, '<leader>hs', function()
			gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
		end, { desc = "Stage hunk" })
		map({'n', 'v'}, '<leader>hr', function()
			gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
		end, { desc = "Reset (delete) hunk" })

		map({'n', 'v'}, '<leader>hS', gitsigns.stage_buffer, { desc = "Stage buffer" })
		map({'n', 'v'}, '<leader>hR', gitsigns.reset_buffer, { desc = "Reset (delete) buffer" })

		-- Unstage
		-- map({'n', 'v'}, '<leader>hu', gitsigns.undo_stage_hunk, { desc = "Unstage hunk" })
		-- map('n', '<leader>hU', gitsigns.reset_buffer_index, { desc = "unstage buffer" })

		map({'n', 'v'}, '<leader>hp', gitsigns.preview_hunk, { desc = "Preview hunk" })
		map({'n', 'v'}, '<leader>hP', gitsigns.preview_hunk_inline, { desc = "Preview hunk (inline)" })

		map({'n', 'v'}, '<leader>hb', function()
			gitsigns.blame_line({ full=true })
		end, { desc = "Blame line" })

		--map({'n', 'v'}, '<leader>hd', require'functions.gitsigns'.diffthis_with_prompt, { desc = "diff this against rev" })
		map({'n', 'v'}, '<leader>hd', gitsigns.diffthis, { desc = "Diff this" })
		map({'n', 'v'}, '<leader>hD', function()
			gitsigns.diffthis('~')
		end, { desc = "Diff against ~" })

		-- List of hunks in buffer
		map({'n', 'v'}, '<leader>hl', function()
			gitsigns.setqflist(0, { use_location_list = true })
		end, { desc = "Loclist buffer hunks" })
		map({'n', 'v'}, '<leader>hL', function()
			gitsigns.setqflist("all", { use_location_list = false })
		end, { desc = "Quickfix all changes" })

		map({'n', 'v'}, '<leader>htb', gitsigns.toggle_current_line_blame, { desc = "Toggle line blame" })
		map({'n', 'v'}, '<leader>htd', gitsigns.toggle_deleted, { desc = "Toggle show deleted" })
		map({'n', 'v'}, '<leader>htc', gitsigns.toggle_word_diff, { desc = "Toggle word diff" })

		-- Text object
		map({'o', 'x'}, 'ih', gitsigns.select_hunk, { desc = "Select hunk" })
	end
})


