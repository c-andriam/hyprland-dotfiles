-- bootstrap lazy.nvim, LazyVim and your plugins

local o = vim.o

o.expandtab = false
o.shiftwidth = 4
o.smartindent = true
o.tabstop = 4
o.softtabstop = 4

vim.api.nvim_create_user_command("Format42", function()
  local filetype = vim.bo.filetype
  if filetype == "c" or filetype == "cpp"  then
    vim.cmd "!c_formatter_42 %"
  else
    print "Not a C/CPP files. This command only formats C/CPP files."
  end
end, {})

require("config.lazy")
