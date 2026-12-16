-- The settings live in the repo's vimrc so plain vim gets them too.
local repo = vim.fn.fnamemodify(vim.fn.resolve(vim.fn.stdpath("config")), ":h")
vim.cmd("source " .. vim.fn.fnameescape(repo .. "/vimrc"))
