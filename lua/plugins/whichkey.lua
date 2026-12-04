vim.cmd.packadd("which-key.nvim")

local wk = require('which-key')
wk.setup {
	delay = 1000,
	presets = {
		operators = false,
		motions = false,
		text_objects = false
	},
	sort = { "group", "natural", "case" },
	win = {
		no_overlap = false,
	},
}
wk.add({
	{'<leader>a',   group = '+terminal' },
	{'<leader>b',   group = '+buffer / bookmark' },
	{'<leader>c',   group = '+cd' },
	{'<leader>d',   group = '+diff' },
	{'<leader>f',   group = '+find' },
	{'<leader>fg',  group = '+git' },
	{'<leader>fG',  group = '+grep' },
	{'<leader>g',   group = '+git' },
	{'<leader>gc',  group = '+commits' },
	{'<leader>gd',  group = '+diffview' },
	{'<leader>h',   group = '+hunk' },
	{'<leader>ht',  group = '+toggle' },
	{'<leader>i',   group = '+insert' },
	{'<leader>id',  group = '+date / time' },
	{'<leader>idd', group = '+date' },
	{'<leader>idt', group = '+time' },
	{'<leader>p',   group = '+harpoon' },
	-- TODO: Remap this to something like <leader>mr..
	--{'<leader>r',   group = '+seeing_is_believing' },
	{'<leader>s',   group = '+snacks' },
	{'<leader>s:',  group = '+commands' },
	{'<leader>sa',  group = '+calls' },
	{'<leader>sg',  group = '+goto' },
	{'<leader>t',   group = '+tab' },
	{'<leader>w',   group = '+window' },
	{'<leader>w+',  desc = 'Increase Height' },
	{'<leader>w-',  desc = 'Decrease Height' },
	{'<leader>w<',  desc = 'Decrease Width' },
	{'<leader>w=',  desc = 'Equally high and wide' },
	{'<leader>w>',  desc = 'Increase Width' },
	{'<leader>w_',  desc = 'Max out the height' },
	{'<leader>wd',  desc = 'Show diagnostics under the cursor' },
	{'<leader>wh',  desc = 'Go to the left window' },
	{'<leader>wH',  desc = 'Move window to the far left' },
	{'<leader>wj',  desc = 'Go to the down window' },
	{'<leader>wJ',  desc = 'Move window to the far bottom' },
	{'<leader>wk',  desc = 'Go to the up window' },
	{'<leader>wK',  desc = 'Move window to the far top' },
	{'<leader>wl',  desc = 'Go to the right window' },
	{'<leader>wL',  desc = 'Move window to the far right' },
	{'<leader>wo',  desc = 'Close all other windows' },
	{'<leader>wq',  desc = 'Quit a window' },
	{'<leader>ws',  desc = 'Split window' },
	{'<leader>wT',  desc = 'Break out into a new tab' },
	{'<leader>wv',  desc = 'Split window vertically' },
	{'<leader>ww',  desc = 'Switch windows' },
	{'<leader>wx',  desc = 'Swap current with next' },
	{'<leader>w|',  desc = 'Max out the width' },
	{'<leader>.',   group = '+multiple cursors' },
	{'<leader>.g',  group = '+selection' },
	{'<leader>T',   desc = 'convert delim to table' },
	{'<leader>tm',  desc = 'table mode toggle' },
	{'<leader>tt',  desc = 'convert to table' },
	{'<leader>V',   group = '+vimwiki' },
	{'<leader>./',  desc = 'select with regex' },
	{'<leader>.\\', desc = 'add cursor @ pos' },
	{'<leader>.A',  desc = 'select all @ pos' },
	{'<leader>.gS', desc = 'last selection' },
	{'<leader>;',   group = "+settings" },
	{'<leader>;l',  group = "+line numbers" },
	{'<leader>9',   desc = 'colorscheme inspect' },
	{'\\D',         group = '+diagnostic' },
	{'\\g',         group = '+generate' },
	{'\\j',         group = '+jump' },
	{'\\d',         group = '+dap' },
	{'\\dt',        group = '+toggle' },
	{'\\dT',        group = '+telescope' },
}, {
	mode = { "n", "v" }
})
wk.add({
}, {
	mode = { "n" }
})
wk.add({
}, {
	mode = { "v" }
})
