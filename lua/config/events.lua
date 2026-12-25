-- [nfnl] fnl/config/events.fnl
local _local_1_ = require("utils")
local augroup = _local_1_.augroup
local autocmd = _local_1_.autocmd
do
  local tmp_9_ = augroup("YankPutHighlight")
  local function _2_()
    return vim.hl.hl_op()
  end
  autocmd(tmp_9_, "TextYankPost", "*", _2_)
  local function _3_()
    return vim.hl.hl_op()
  end
  autocmd(tmp_9_, "TextPutPost", "*", _3_)
end
do
  local tmp_9_ = augroup("DocumentHighlight")
  local function _4_()
    return vim.lsp.buf.clear_references()
  end
  autocmd(tmp_9_, {"CursorMoved", "InsertEnter"}, "*", _4_)
end
do
  local tmp_9_ = augroup("AutoQuickFix")
  local function _5_()
    return (vim.cmd("cwindow") and nil)
  end
  autocmd(tmp_9_, "QuickFixCmdPost", "grep", _5_)
end
local function _10_(_6_)
  local _arg_7_ = _6_.data
  local _arg_8_ = _arg_7_.params
  local _arg_9_ = _arg_8_.value
  local title = _arg_9_.title
  local message = _arg_9_.message
  local kind = _arg_9_.kind
  local percentage = _arg_9_.percentage
  local client_id = _arg_7_.client_id
  local _11_
  if (kind ~= "end") then
    _11_ = "running"
  else
    _11_ = "success"
  end
  vim.api.nvim_echo({{(message or "done")}}, false, {id = ("lsp." .. client_id .. "." .. title), kind = "progress", source = "vim.lsp", title = title, status = _11_, percent = percentage})
  return nil
end
autocmd(augroup("LspProg"), "LspProgress", "*", _10_)
local function _13_()
  local cmdtype = vim.v.event.cmdtype
  local abort = vim.v.event.abort
  local function _14_()
    if (((cmdtype == "/") or (cmdtype == "?")) and not abort) then
      local leap = require("leap")
      return leap.leap({pattern = vim.fn.getreg("/"), windows = require("leap.user").get_focusable_windows(), opts = {safe_labels = "", labels = leap.opts.safe_labels:gsub("[nN/?]", ""), vim_opts = {["wo.conceallevel"] = vim.wo.conceallevel}}})
    else
      return nil
    end
  end
  vim.schedule(_14_)
  return nil
end
return autocmd(augroup("JumpOnSearch"), "CmdlineLeave", "*", _13_)
