if vim.env.TERM == "linux" then
	vim.api.nvim_create_autocmd("VimLeave", {
		callback = function()
			io.write("\n")
		end,
	})
elseif vim.env.TERM == "xterm-kitty" then
	vim.api.nvim_set_hl(0, "Normal", { bg = "NONE", ctermbg = "NONE" })
	vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE", ctermbg = "NONE" })
	vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE", ctermbg = "NONE" })
	vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "NONE", ctermbg = "NONE" })
end

vim.opt.number = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false

vim.opt.linebreak = true
vim.opt.breakindent = true

vim.opt.spell = true
vim.opt.spelllang = { "en", "es", "pt" }

