-- Silence Neovim's noisy W325 notification while preserving swapfile safety.
--
-- Nvim 0.12's default SwapExists handler auto-selects "edit" when the existing
-- swapfile belongs to another running Nvim process owned by you, but it also
-- emits:
--   W325: Ignoring swapfile from Nvim process ...
-- Install the same handler without the notification. If the swapfile looks like
-- a real recovery situation, keep Neovim's normal prompt.
pcall(vim.api.nvim_del_augroup_by_name, "nvim.swapfile")

vim.api.nvim_create_autocmd("SwapExists", {
  group = vim.api.nvim_create_augroup("user_silent_running_nvim_swapfile", { clear = true }),
  pattern = "*",
  callback = function()
    local info = vim.fn.swapinfo(vim.v.swapname)
    local passwd = vim.uv.os_get_passwd()
    local user = passwd and passwd.username or ""
    local iswin = vim.fn.has("win32") == 1

    if info.error or info.pid <= 0 or (not iswin and info.user ~= user) then
      vim.v.swapchoice = "" -- Show the normal recovery prompt.
      return
    end

    vim.v.swapchoice = "e" -- Silently edit when your other running Nvim owns the swapfile.
  end,
})
