vim.cmd.packadd("snacks.nvim")

require("snacks").setup({
	image = { enabled = false },
	bigfile = { enabled = true },
	dashboard = { enabled = false },
	dim = { enabled = false },
	explorer = { enabled = true, },
	indent = { enabled = true },
	input = { enabled = true },
	notifier = { enabled = true },
	quickfile = { enabled = true },
	scope = { enabled = true },
	scroll = { enabled = false },
	statuscolumn = { enabled = true },
	words = { enabled = true },
	picker = {
		enabled = true,
		prompt = "> ",
		icons = {
			files = {
				enabled = true,
				dir = "+ ",
				dir_open = "- ",
				file = ""
			},
			tree = {
				vertical = "│ ",
				middle   = "├╴",
				last     = "└╴",
			},
			git = {
				staged    = "S",
				added     = "+",
				deleted   = "-",
				ignored   = "I",
				modified  = "M",
				renamed   = "R",
				unmerged  = "U",
				untracked = "?",
			},
		},
		sources = {
			explorer = {
				prompt = "> ",
				follow_file = false,
				layout = {
					layout = { position = "right" }
				},
				win = {
					list = {
						keys = {
							["<"] = "explorer_up",
							["<CR>"] = "confirm",
							["<Tab>"] = "confirm",
							["w"] = "explorer_close", -- close directory
							["n"] = "explorer_add",
							["d"] = "explorer_del",
							["r"] = "explorer_rename",
							["c"] = "explorer_copy",
							["o"] = "explorer_open", -- open with system application
							["P"] = "toggle_preview",
							["y"] = { "explorer_yank", mode = { "n", "x" } },
							["p"] = "explorer_paste",
							["R"] = "explorer_update",
							[">"] = "explorer_focus",
							["gi"] = "toggle_ignored",
							["gh"] = "toggle_hidden",
							["q"] = "explorer_close_all",
							["m"] = "select_and_next",
							["M"] = "select_and_prev",
							["<c-m>"] = "explorer_move",
							["<leader>/"] = "picker_grep",
							["<c-t>"] = "terminal",
							["]g"] = "explorer_git_next",
							["[g"] = "explorer_git_prev",
							["]d"] = "explorer_diagnostic_next",
							["[d"] = "explorer_diagnostic_prev",
							["]w"] = "explorer_warn_next",
							["[w"] = "explorer_warn_prev",
							["]e"] = "explorer_error_next",
							["[e"] = "explorer_error_prev",
						},
					},
				},
			},

			projects = {
				recent = false,
				projects = {
					"~/repos/ai",
					"~/repos/cpp",
					"~/repos/docker",
				}
			},
		},
	},
})


vim.keymap.set("n", "<leader>ff", function()
	Snacks.picker.files()
end, { desc = "Find files" })

vim.keymap.set("n", "<leader>f1", function()
	Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find config files" })

vim.keymap.set("n", "<leader>fb", function()
	Snacks.picker.buffers()
end, { desc = "Buffers" })

vim.keymap.set("n", "<leader><space>", function()
	Snacks.picker.smart()
end, { desc = "Smart Find Files" })

vim.keymap.set("n", "<leader>fe", function()
	Snacks.explorer()
end, { desc = "File Explorer" })

vim.keymap.set("n", "<leader>fp", function()
	Snacks.picker.projects()
end, { desc = "Projects" })

vim.keymap.set("n", "<leader>fr", function()
 Snacks.picker.recent()
end, { desc = "Recent" })

vim.keymap.set("n", '<leader>f"', function()
 Snacks.picker.registers()
end, { desc = "Registers" })

vim.keymap.set("n", "<leader>fa", function()
 Snacks.picker.autocmds()
end, { desc = "Autocmds" })

vim.keymap.set("n", "<leader>fh", function()
 Snacks.picker.help()
end, { desc = "Help Pages" })

vim.keymap.set("n", "<leader>fH", function()
 Snacks.picker.highlights()
end, { desc = "Highlights" })

vim.keymap.set("n", "<leader>fm", function()
 Snacks.picker.marks()
end, { desc = "Marks" })

vim.keymap.set("n", "<leader>fM", function()
 Snacks.picker.man()
end, { desc = "Man Pages" })

vim.keymap.set("n", "<leader>fgg", function()
	Snacks.picker.git_files()
end, { desc = "Find Git Files" })

vim.keymap.set("n", "<leader>fgb", function()
 Snacks.picker.git_branches()
end, { desc = "Git Branches" })

vim.keymap.set({"n", "v"}, "<leader>fgB", function()
 Snacks.gitbrowse()
end, { desc = "Git Browse"})

vim.keymap.set("n", "<leader>fgl", function()
 Snacks.picker.git_log()
end, { desc = "Git Log" })

vim.keymap.set("n", "<leader>fgL", function()
 Snacks.picker.git_log_line()
end, { desc = "Git Log Line" })

vim.keymap.set("n", "<leader>fgs", function()
 Snacks.picker.git_status()
end, { desc = "Git Status" })

vim.keymap.set("n", "<leader>fgS", function()
 Snacks.picker.git_stash()
end, { desc = "Git Stash" })

vim.keymap.set("n", "<leader>fgd", function()
 Snacks.picker.git_diff()
end, { desc = "Git Diff (Hunks)" })

vim.keymap.set("n", "<leader>fgf", function()
 Snacks.picker.git_log_file()
end, { desc = "Git Log File" })

vim.keymap.set("n", "<leader>fgi", function()
 Snacks.picker.gh_issue()
end, { desc = "GitHub Issues (open)" })

vim.keymap.set("n", "<leader>fgI", function()
 Snacks.picker.gh_issue({ state = "all" })
end, { desc = "GitHub Issues (all)" })

vim.keymap.set("n", "<leader>fgp", function()
 Snacks.picker.gh_pr()
end, { desc = "GitHub Pull Requests (open)" })

vim.keymap.set("n", "<leader>fgP", function()
 Snacks.picker.gh_pr({ state = "all" })
end, { desc = "GitHub Pull Requests (all)" })

vim.keymap.set({"n", "t"}, "<leader>gl", function()
 Snacks.git.blame_line()
end, { desc = "Git Blame Line" })

vim.keymap.set("n", "<leader>f/", function()
	Snacks.picker.grep()
end, { desc = "Grep" })

vim.keymap.set("n", "<leader>/", function()
 Snacks.picker.lines()
end, { desc = "Buffer Lines" })

vim.keymap.set("n", "<leader>fGb", function()
 Snacks.picker.grep_buffers()
end, { desc = "Grep Open Buffers" })

vim.keymap.set({"n", "x"}, "<leader>fGw", function()
 Snacks.picker.grep_word()
end, { desc = "Visual selection or word" })

vim.keymap.set("n", '<leader>fG/', function()
 Snacks.picker.search_history()
end, { desc = "Search History" })

vim.keymap.set("n", "<leader>sn", function()
	Snacks.picker.notifications()
end, { desc = "Notification History" })

vim.keymap.set("n", "<leader>sN",  function()
 Snacks.notifier.show_history()
end, { desc = "Notification History" })

vim.keymap.set("n", "<leader>sh", function()
 Snacks.notifier.hide()
end, { desc = "Dismiss All Notifications" })

vim.keymap.set("n", "<leader>si", function()
 Snacks.picker.icons()
end, { desc = "Icons" })

vim.keymap.set("n", "<leader>s:h", function()
 Snacks.picker.command_history()
end, { desc = "Command History" })

vim.keymap.set("n", "<leader>s::", function()
 Snacks.picker.commands()
end, { desc = "Commands" })

vim.keymap.set("n", "<leader>sd", function()
 Snacks.picker.diagnostics()
end, { desc = "Diagnostics" })

vim.keymap.set("n", "<leader>sD", function()
 Snacks.picker.diagnostics_buffer()
end, { desc = "Buffer Diagnostics" })

vim.keymap.set("n", "<leader>sj", function()
 Snacks.picker.jumps()
end, { desc = "Jumps" })

vim.keymap.set("n", "<leader>sk", function()
 Snacks.picker.keymaps()
end, { desc = "Keymaps" })

vim.keymap.set("n", "<leader>sl", function()
 Snacks.picker.loclist()
end, { desc = "Location List" })

-- vim.keymap.set("n", "<leader>sp", function()
--  Snacks.picker.lazy()
-- end, { desc = "Search for Plugin Spec" })

vim.keymap.set("n", "<leader>sq", function()
 Snacks.picker.qflist()
end, { desc = "Quickfix List" })

vim.keymap.set("n", "<leader>sR", function()
 Snacks.picker.resume()
end, { desc = "Resume" })

vim.keymap.set("n", "<leader>su", function()
 Snacks.picker.undo()
end, { desc = "Undo History" })

vim.keymap.set("n", "<leader>sc", function()
 Snacks.picker.colorschemes()
end, { desc = "Colorschemes" })

vim.keymap.set("n", "<leader>bd", function()
 Snacks.bufdelete()
end, { desc = "Delete Buffer" })

vim.keymap.set("n", "<leader>Z",  function()
 Snacks.zen.zoom()
end, { desc = "Toggle Zoom" })

vim.keymap.set("n", "<leader>.",  function()
 Snacks.scratch()
end, { desc = "Toggle Scratch Buffer" })

vim.keymap.set("n", "<leader>>",  function()
 Snacks.scratch.select()
end, { desc = "Select Scratch Buffer" })

vim.keymap.set("n", "<leader>sgd", function()
 Snacks.picker.lsp_definitions()
end, { desc = "Goto Definition" })

vim.keymap.set("n", "<leader>sgD", function()
 Snacks.picker.lsp_declarations()
end, { desc = "Goto Declaration" })

vim.keymap.set("n", "<leader>sgr", function()
 Snacks.picker.lsp_references()
end, { nowait = true, desc = "References" })

vim.keymap.set("n", "<leader>sgi", function()
 Snacks.picker.lsp_implementations()
end, { desc = "Goto Implementation" })

vim.keymap.set("n", "<leader>sgt", function()
 Snacks.picker.lsp_type_definitions()
end, { desc = "Goto T[y]pe Definition" })

vim.keymap.set("n", "<leader>sai", function()
 Snacks.picker.lsp_incoming_calls()
end, { desc = "C[a]lls Incoming" })

vim.keymap.set("n", "<leader>sao", function()
 Snacks.picker.lsp_outgoing_calls()
end, { desc = "C[a]lls Outgoing" })

vim.keymap.set("n", "<leader>sgs", function()
 Snacks.picker.lsp_symbols()
end, { desc = "LSP Symbols" })

vim.keymap.set("n", "<leader>sgS", function()
 Snacks.picker.lsp_workspace_symbols()
end, { desc = "LSP Workspace Symbols" })

-- vim.keymap.set("n", "<leader>cR", function()
--  Snacks.rename.rename_file()
-- end, { desc = "Rename File" })

vim.keymap.set("n", "<c-/>",      function()
 Snacks.terminal()
end, { desc = "Toggle Terminal" })

-- vim.keymap.set({"n", "t"}, "s]]",         function()
--  Snacks.words.jump(vim.v.count1)
-- end, { desc = "Next Reference" })

-- vim.keymap.set({"n", "t"}, "s[[",         function()
--  Snacks.words.jump(-vim.v.count1)
-- end, { desc = "Prev Reference" })

-- Setup some globals for debugging (lazy-loaded)
_G.dd = function(...)
	Snacks.debug.inspect(...)
end
_G.bt = function()
	Snacks.debug.backtrace()
end

-- Override print to use snacks for `:=` command
if vim.fn.has("nvim-0.11") == 1 then
	vim._print = function(_, ...)
		dd(...)
	end
else
	vim.print = _G.dd 
end

-- Create some toggle mappings
Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>;s")
Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>;w")
Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>;L")
Snacks.toggle.diagnostics():map("<leader>;d")
Snacks.toggle.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map("<leader>;*")
Snacks.toggle.treesitter():map("<leader>;t")
Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>;b")
Snacks.toggle.inlay_hints():map("<leader>;h")
Snacks.toggle.indent():map("<leader>;g")
