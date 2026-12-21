vim.opt_local.commentstring = "# %s"

vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2

if vim.fn.executable("uiua") == 1 then
	vim.bo.formatprg = "uiua fmt --io"
end
