-- [nfnl] fnl/config/commands.fnl
local function _3_(_1_)
  local _arg_2_ = _1_.fargs
  local kind = _arg_2_[1]
  local name = _arg_2_[2]
  local _let_4_ = vim.pack.get({name}, {info = false})
  local _let_5_ = _let_4_[1]
  local active = _let_5_.active
  local path = _let_5_.path
  if not PackHook.run({name = name, kind = kind, active = active, path = path}) then
    return vim.notify(("No " .. kind .. " hook available for plugin " .. name))
  else
    return nil
  end
end
local function _7_(_, cmdline, _0)
  local hooks = PackHook.get()
  local case_8_ = vim.split(cmdline, " ", {trimempty = true})
  if ((_G.type(case_8_) == "table") and (nil ~= case_8_[1]) and (nil ~= case_8_[2])) then
    local cmd = case_8_[1]
    local kind = case_8_[2]
    if (nil ~= hooks) then
      local tmp_3_ = hooks[kind]
      if (nil ~= tmp_3_) then
        return vim.tbl_keys(tmp_3_)
      else
        return nil
      end
    else
      return nil
    end
  elseif ((_G.type(case_8_) == "table") and (nil ~= case_8_[1])) then
    local cmd = case_8_[1]
    return vim.tbl_keys(hooks)
  else
    local _1 = case_8_
    return {}
  end
end
return vim.api.nvim_create_user_command("PackRunHook", _3_, {nargs = "+", complete = _7_})
