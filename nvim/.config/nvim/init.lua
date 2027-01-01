require("config.options")
require("config.packages")
require("config.plugins")
require("config.keymaps")
require("config.autocmds")
require("config.globals")

if vim.g.vscode then
	local vscode = require("vscode")
	vim.keymap.set("n", "G", function()
		vim.cmd("normal! G")
		vscode.action("revealLine", { args = { lineNumber = vim.fn.line("."), at = "center" } })
	end)
end
-- vim: ts=2 sts=2 sw=2 et
