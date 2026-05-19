return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        component_separators = { left = "", right = "" },
        globalstatus = true,
        section_separators = { left = "", right = "" },
        theme = "auto",
      })

      opts.sections = opts.sections or {}
      opts.sections.lualine_a = {
        { "mode", separator = { left = "", right = "" }, padding = { left = 1, right = 2 } },
      }
      opts.sections.lualine_z = {
        { "location", separator = { left = "", right = "" }, padding = { left = 2, right = 1 } },
      }
    end,
  },
  {
    "akinsho/bufferline.nvim",
    opts = function(_, opts)
      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        always_show_bufferline = false,
        diagnostics = "nvim_lsp",
        indicator = { style = "underline" },
        modified_icon = "●",
        separator_style = "slant",
        show_buffer_close_icons = false,
      })

      local ok, bufferline_theme = pcall(require, "catppuccin.special.bufferline")
      if ok then
        opts.highlights = bufferline_theme.get_theme()
      end
    end,
  },
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      opts.presets = vim.tbl_deep_extend("force", opts.presets or {}, {
        command_palette = true,
        inc_rename = true,
        long_message_to_split = true,
        lsp_doc_border = true,
      })

      opts.views = vim.tbl_deep_extend("force", opts.views or {}, {
        cmdline_popup = {
          border = {
            style = "rounded",
            padding = { 0, 1 },
          },
          position = {
            col = "50%",
            row = "40%",
          },
          size = {
            height = "auto",
            width = 60,
          },
        },
        popupmenu = {
          border = {
            style = "rounded",
            padding = { 0, 1 },
          },
          position = {
            col = "50%",
            row = "47%",
          },
          size = {
            height = 10,
            width = 60,
          },
        },
      })

      -- Suppress benign warning when another active nvim process owns a swapfile.
      -- This commonly appears during intentional multi-instance workflows.
      opts.routes = vim.list_extend(opts.routes or {}, {
        {
          filter = {
            event = "msg_show",
            find = "W325: Ignoring swapfile from Nvim process",
          },
          skip = true,
        },
      })
    end,
  },
}
