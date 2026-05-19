return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      float = {
        solid = true,
        transparent = false,
      },
      term_colors = true,
      transparent_background = false,
      dim_inactive = {
        enabled = true,
        percentage = 0.12,
      },
      styles = {
        booleans = { "italic" },
        comments = { "italic" },
        conditionals = { "italic" },
        keywords = { "italic" },
        types = { "bold" },
      },
      integrations = {
        blink_cmp = true,
        flash = true,
        gitsigns = true,
        grug_far = true,
        lsp_trouble = true,
        lualine = true,
        mason = true,
        mini = true,
        noice = true,
        snacks = {
          enabled = true,
          indent_scope_color = "mauve",
        },
        treesitter = true,
        which_key = true,
      },
      custom_highlights = function(colors)
        return {
          CursorLine = { bg = colors.surface0 },
          CursorLineNr = { fg = colors.peach, style = { "bold" } },
          FloatBorder = { fg = colors.mauve, bg = colors.mantle },
          FloatTitle = { fg = colors.crust, bg = colors.mauve, style = { "bold" } },
          FoldColumn = { fg = colors.overlay1, bg = colors.base },
          LineNr = { fg = colors.overlay0 },
          NormalFloat = { bg = colors.mantle },
          Pmenu = { bg = colors.mantle },
          PmenuSel = { bg = colors.surface0, fg = colors.text, style = { "bold" } },
          SignColumn = { bg = colors.base },
          SnacksDashboardDesc = { fg = colors.text },
          SnacksDashboardFooter = { fg = colors.overlay1, style = { "italic" } },
          SnacksDashboardHeader = { fg = colors.mauve, style = { "bold" } },
          SnacksDashboardIcon = { fg = colors.peach, style = { "bold" } },
          SnacksDashboardKey = { fg = colors.green, style = { "bold" } },
          SnacksIndent = { fg = colors.surface1 },
          SnacksIndentScope = { fg = colors.mauve },
          Visual = { bg = colors.surface1, style = { "bold" } },
          WinSeparator = { fg = colors.surface1, bg = colors.base },
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      indent = {
        chunk = {
          enabled = true,
          char = {
            corner_bottom = "╰",
            corner_top = "╭",
            horizontal = "─",
            vertical = "│",
          },
        },
        indent = {
          char = "│",
        },
        scope = {
          char = "│",
        },
      },
      notifier = {
        style = "compact",
        timeout = 3000,
        top_down = false,
      },
      styles = {
        input = {
          border = "rounded",
          title_pos = "center",
        },
        notification = {
          border = "rounded",
          wo = {
            winblend = 0,
          },
        },
      },
      dashboard = {
        preset = {
          header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
          ]],
          keys = {
            { icon = " ", key = "f", desc = "Find file", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "g", desc = "Find text", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = " ", key = "r", desc = "Recent files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            {
              icon = " ",
              key = "c",
              desc = "Config",
              action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            },
            { icon = " ", key = "s", desc = "Restore session", section = "session" },
            { icon = " ", key = "x", desc = "Lazy extras", action = ":LazyExtras" },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
        sections = {
          { section = "header", padding = 1 },
          { section = "keys", gap = 1, padding = 1 },
          { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
          { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
          { section = "startup" },
        },
      },
    },
  },
}
