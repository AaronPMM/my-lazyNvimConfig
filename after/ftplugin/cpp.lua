_G.MyCppIndentExpr = function()
  local line = vim.fn.getline(vim.v.lnum)

  if line:match("^%s*public%s*:%s*$")
    or line:match("^%s*private%s*:%s*$")
    or line:match("^%s*protected%s*:%s*$") then
    local sw = vim.bo.shiftwidth
    if sw == 0 then
      sw = vim.bo.tabstop
    end

    local prev = vim.fn.prevnonblank(vim.v.lnum - 1)
    if prev > 0 then
      local prev_indent = vim.fn.indent(prev)
      return math.max(prev_indent - sw, 0)
    end
    return 0
  end

  return _G.LazyVim.treesitter.indentexpr()
end

vim.bo.indentexpr = "v:lua.MyCppIndentExpr()"
vim.opt_local.indentkeys:append(",0{,0},0),:,0#,!^F,o,O,e")
