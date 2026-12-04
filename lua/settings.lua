local opt = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = ","

opt.number = true          -- Line numbrs
opt.signcolumn = "yes"     -- Reserve gutter space for things like gitsigns
opt.cursorline = false     -- Do not highlight cursor line
opt.laststatus = 3         -- Single global status line
opt.wrap = false           -- Disable visual line wrapping
opt.colorcolumn="80,120"   -- Line indicators for 80/120 widths
opt.list = true            -- Display whitespace chars
opt.listchars = {
	tab = '> ',            -- Tab
	trail = '·',           -- Trailing spaces
	extends = '❯',         -- Text beyond right edge
	precedes = '❮',        -- Text beyond left edge
	nbsp = '·',            -- Spaces
	eol = ' ',             -- End of line marker
}
opt.tabstop = 4            -- 4-char tab width
opt.softtabstop = 4        -- 4-char tab stop?
opt.shiftwidth = 4         -- 4-char indent shift
opt.shiftround = true      -- Round up to shiftwidth
opt.ignorecase = true      -- Ignore case when searching
opt.smartcase = true       -- Case-sensitive search when uppercase is used
opt.formatoptions:remove({ -- Remove annoying automatic line wrap options
	'o',                   -- Don't continue comments when opening lines with o/O
	'r',                   -- Don't continue comments when pressing Enter
	't',                   -- Don't auto wrap regular text at textwidth
	'c'                    -- Don't auto wrap comments at text width
})
opt.splitright = true      -- Open vertical splits to right
opt.splitbelow = true      -- Open horizontal splits below
opt.updatetime = 300       -- Trigger CursorHold after 300ms of inactivity
opt.inccommand = 'split'   -- Preview substitutions in a split while typing
opt.undofile = true        -- Persist undo history across sessions
opt.pumheight = 10         -- Limit completion popup height to 10 entries
opt.wildignore:append({    -- Exclude paths from filename completion and expansion
	'**/node_modules/**',
	'*/.hg/*',
	'*/.svn/*'
})
opt.showmode = false       -- Hides "--INSERT-- and other mode indicators
opt.showtabline = 2        -- Always show tab line
opt.foldcolumn = '1'       -- Reserve space for fold indicators
opt.mouse = 'a'            -- Mouse support
opt.mousemodel = 'extend'  -- Right-click extends selection
opt.fillchars = {          -- Characters used for folds, splits, and diffs
	fold = '─',            -- Fill closed fold line with char
	foldopen = '○',        -- Open fold indicator
	foldclose = '●',       -- Closed fold indicator
	vert = '│',            -- Vertical char between split windows
	diff = '/',            -- Fill deleted lines with char
}
opt.showmatch = true            -- Briefly highlights matching bracket inserted
opt.conceallevel = 2            -- Hide concealable text
opt.jumpoptions = 'stack'       -- Jumplist nav behaves like stack
opt.switchbuf:append('useopen') -- Reuse window displaying target buffer
opt.expandtab = false           -- Use tabs not spaces
opt.textwidth = 80              -- Up to 80 chars before wrapping
opt.completeopt = {             -- Display completion menus without pre-inserting or auto selecting candidates
	'menu',
	'menuone',
	'noselect'
}
opt.shortmess:append('c') -- Suppress certain completion messages
opt.path:append('**')     -- Add recursive dir searching for file-nav comments
opt.linebreak = true      -- If wrapping is on, break at word boundaries
opt.showbreak = '│'       -- Displays at start of visually wrapped lines
opt.foldlevel = 99        -- Keep folds open by default
opt.smartindent = true    -- C-style automatic indentation
opt.breakindent = false   -- Whether to preserve indentation on visually wrapped lines
opt.breakindentopt = 'shift:0,min:10,sbr' -- Wrapped-line settings

vim.g.vim_json_conceal = 0 -- Disable syntax concealment in JSON files
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1


--------------------------------------------------------------------------------
-- Plugin Settings
--------------------------------------------------------------------------------

-- Colorizer
vim.g.colorizer_skip_comments = 0

-- Bookmarks
vim.g.bookmark_no_default_key_mappings = 1

-- EasyMotion
vim.g.EasyMotion_do_mapping = 0

-- Vim-Sneak
vim.cmd[[ let g:sneak#default_mappings=0 ]]

-- Rainbow
vim.g.rainbow_active = 1
vim.g.rainbow_conf = {
    guifgs = {
        '#ffcc5c',
        '#11f0c3',
        '#ff77ff',
    }
}

-- Markdown
vim.g.table_mode_corner = '|'
vim.g.vim_markdown_conceal = 0
vim.g.vim_markdown_conceal_code_blocks = 0
vim.g.vim_markdown_auto_insert_bullets = 0
vim.g.vim_markdown_new_list_item_indent = 0
vim.g.vim_markdown_strikethrough = 1
vim.g.vim_markdown_follow_anchor = 1
vim.g.vim_markdown_frontmatter = 1
vim.g.vim_markdown_toml_frontmatter = 1
vim.g.vim_markdown_json_frontmatter = 1

-- Markdown Preview
vim.g.mkdp_auto_close = 0
vim.g.mkdp_browser = 'firefox'

-- Gundo
if vim.fn.has('python3') then
    vim.g.gundo_prefer_python3 = 1
end

-- FZF
vim.g.fzf_layout = {
    window = 'silent  botright 16split enew'
}
vim.cmd [[
command! -bang -nargs=? -complete=dir Files call fzf#vim#files(<q-args>, {'options': ['--layout=reverse', '--info=inline', '--preview', 'cat {}']}, <bang>0)
command! -bang -nargs=* Rg call fzf#vim#grep('rg --column --line-number --no-heading --color=always --smart-case -- '.shellescape(<q-args>), 1, {'options': ['--layout=reverse', '--info=inline', '--preview', 'cat {}']}, <bang>0)
]]

-- Lexima
vim.g.lexima_enable_basic_rules = 1

-- Symbols Outline
vim.g.symbols_outline = {
    relative_width = false,
    width = 50,
    highlight_hovered_item = false,
    keymaps = {
        focus_location = '<CR>',
        goto_location = '<S-CR>',
        hover_symbol = '<C-p>',
    },
    symbols = {
        File =          { icon = "file" },
        Module =        { icon = "module" },
        Namespace =     { icon = "namespace" },
        Package =       { icon = "package" },
        Class =         { icon = "class" },
        Method =        { icon = "method" },
        Property =      { icon = "prop" },
        Field =         { icon = "field" },
        Constructor =   { icon = "constructor" },
        Enum =          { icon = "enum" },
        Interface =     { icon = "interface" },
        Function =      { icon = "func" },
        Variable =      { icon = "var" },
        Constant =      { icon = "const" },
        String =        { icon = "str" },
        Number =        { icon = "num" },
        Boolean =       { icon = "bool" },
        Array =         { icon = "array" },
        Object =        { icon = "obj" },
        Key =           { icon = "key" },
        Null =          { icon = "null" },
        EnumMember =    { icon = "enum val" },
        Struct =        { icon = "struct" },
        Event =         { icon = "event" },
        Operator =      { icon = "operator" },
        TypeParameter = { icon = "type" },
    }
}

-- Floaterm
vim.g.floaterm_borderchars = "━┃━┃┏┓┛┗"
vim.g.floaterm_width = 0.9
vim.g.floaterm_height = 0.9
vim.g.floaterm_autoinsert = false

-- Visual Multi Cursors
vim.g.VM_leader = '<leader>.'
vim.g.VM_theme = 'ocean'

-- Windows Powershell Configuration
if vim.fn.has("win32") == 1 then
	vim.cmd([[
		set noshelltemp
		let &shell = 'powershell'
		let &shellcmdflag = '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command '
		let &shellcmdflag .= '[Console]::InputEncoding=[Console]::OutputEncoding-[System.Text.UTF8Encoding]::new();'
		let &shellcmdflag .= '$PSDefaultParameterValues[''Out-File:Encoding'']=''utf8'';'
		let &shellpipe = '> %s 2>&1'
		set shellquote= shellxquote=
	]])

	if vim.fn.executables('pwsh') == 1 then
		vim.cmd([[
			let &shell = 'pwsh'
			let &shellcmdflag .= '$PSStyle.OutputRendering = ''PlainText'';'
			" Workaround (may not be needed in future version of pwsh):
			let $__SuppressAnsiEscapeSequences = 1
		]])
	end
end

-- Highlight $() and other items in shell scripts
if vim.g.is_posix == nil
	and vim.g.is_bash == nil
	and vim.g.is_kornshell == nil
	and vim.g.is_dash == nil
then
	vim.g.is_posix = 1
end
