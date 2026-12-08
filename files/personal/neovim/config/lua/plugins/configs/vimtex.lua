vim.g.vimtex_view_method = "zathura_simple"
vim.g.vimtex_view_automatic = 0

vim.g.vimtex_quickfix_open_on_warning = 0
vim.g.vimtex_quickfix_autoclose_after_keystrokes = 1

vim.g.vimtex_imaps_leader = "@"

vim.g.vimtex_mappings_disable = { i = { "]]" } }

vim.g.vimtex_syntax_nospell_comments = 1

vim.keymap.set("n", "dsm", "<Plug>(vimtex-env-delete-math)", { buffer = true })
vim.keymap.set("n", "csm", "<Plug>(vimtex-env-change-math)", { buffer = true })
vim.keymap.set("n", "tsm", "<Plug>(vimtex-env-toggle-math)", { buffer = true })

vim.keymap.set({ "o", "x" }, "am", "<Plug>(vimtex-a$)", { buffer = true })
vim.keymap.set({ "o", "x" }, "im", "<Plug>(vimtex-i$)", { buffer = true })
vim.keymap.set({ "o", "x" }, "ai", "<Plug>(vimtex-am)", { buffer = true })
vim.keymap.set({ "o", "x" }, "ii", "<Plug>(vimtex-im)", { buffer = true })

local function open_viewer()
	vim.cmd("VimtexView")
end

local function close_viewer()
	vim.cmd("VimtexClean")
end

vim.api.nvim_create_augroup("vimtex", {})
vim.api.nvim_create_autocmd("User", {
	pattern = "VimtexEventCompileSuccess",
	group = "vimtex",
	callback = open_viewer,
})
vim.api.nvim_create_autocmd("User", {
	pattern = "VimtexEventQuit",
	group = "vimtex",
	callback = close_viewer,
})
