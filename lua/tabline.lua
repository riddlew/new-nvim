-- Tabby-style tabline. Each tab shows "N: label", where label is the name set
-- with :TabRename, or else the file name, adding parent directories only when
-- another tab has a different file with the same name, e.g. "lua/winbar.lua"
-- and "plugins/winbar.lua".

local M = {}

local function shortest_unique_suffix(path, paths)
  local segments = vim.split(path, "/", { plain = true })
  for depth = 1, #segments do
    local suffix = table.concat(segments, "/", #segments - depth + 1)
    local is_ambiguous = vim.iter(paths):any(function(other)
      return other ~= path and (other == suffix or vim.endswith(other, "/" .. suffix))
    end)
    if not is_ambiguous then
      return suffix
    end
  end
  return path
end

function M.render()
  local tabpages = vim.api.nvim_list_tabpages()
  local current_tabpage = vim.api.nvim_get_current_tabpage()
  -- Renamed tabs don't show their file, so it can't clash with other labels
  local tab_paths = vim.tbl_map(function(tabpage)
    if vim.t[tabpage].tab_name then
      return ""
    end
    return vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(vim.api.nvim_tabpage_get_win(tabpage)))
  end, tabpages)

  local parts = {}
  for i, tabpage in ipairs(tabpages) do
    local path = tab_paths[i]
    local label = vim.t[tabpage].tab_name
      or (path == "" and "[No Name]" or shortest_unique_suffix(path, tab_paths))

    table.insert(parts, table.concat({
      tabpage == current_tabpage and "%#TabLineSel#" or "%#TabLineFill#",
      "%" .. i .. "T",
      " ",
      i,
      ": ",
      (label:gsub("%%", "%%%%")),
      " ",
    }))
  end

  table.insert(parts, "%#TabLineFill#%T")
  return table.concat(parts)
end

vim.api.nvim_create_user_command("TabRename", function(opts)
  local name = vim.trim(opts.args)
  -- "_" and "%" also clear the name, matching the old tabby convention
  vim.t.tab_name = not vim.list_contains({ "", "_", "%" }, name) and name or nil
  vim.cmd.redrawtabline()
end, { nargs = "?", desc = "Rename the current tab; no argument restores the file name" })

vim.o.tabline = "%!v:lua.require'tabline'.render()"

return M
