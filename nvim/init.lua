vim.g.leader=' '
vim.opt.relativenumber=true
vim.opt.number=true

function colorscheme(color) 
	vim.cmd("colorscheme " .. color)
end

colorscheme("desert")

require("config.lazy")
require("core.keymaps")
require("core.file_explorer")
