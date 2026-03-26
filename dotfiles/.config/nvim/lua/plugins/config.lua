return {
  -- THEME (onedark par défaut, mais tu peux choisir catppuccin ou autre)
  {
    "navarasu/onedark.nvim",
    opts = {
      transparent = true,
      style = "deep",
      lualine = { transparent = true },
    },
    config = function(_, opts)
      require("onedark").setup(opts)
      vim.cmd.colorscheme("onedark")  -- force le thème ici
    end,
  },

  -- TU PEUX DÉCOMMENTER SI TU PRÉFÈRES CATPPUCCIN
  -- {
  --   "catppuccin/nvim",
  --   name = "catppuccin",
  --   priority = 1000,
  --   config = function()
  --     require("catppuccin").setup({
  --       flavour = "mocha",
  --       transparent_background = true,
  --     })
  --     vim.cmd.colorscheme("catppuccin-mocha")
  --   end
  -- },

  -- LUALINE
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          icons_enabled = true,
          theme = "auto",
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
          globalstatus = false,
        },
      })
    end,
  },

  -- TELESCOPE avec bordures arrondies
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup{
        defaults = {
          borderchars = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" },
          winblend = 0,
        }
      }
    end,
  },

  -- NVIM-CMP avec bordures arrondies
  {
    "hrsh7th/nvim-cmp",
    config = function()
      require'cmp'.setup {
        window = {
          completion = require'cmp'.config.window.bordered(),
          documentation = require'cmp'.config.window.bordered(),
        }
      }
    end,
  },

  -- SNACKS (terminal flottant arrondi)
  {
    "folke/snacks.nvim",
    opts = {
      terminal = {
        win = {
          position = "float",
          border = "rounded",
        },
      },
    },
  },

  -- LSP: Bordures arrondies partout
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
        vim.lsp.handlers.hover, { border = "rounded" }
      )
      vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(
        vim.lsp.handlers.signature_help, { border = "rounded" }
      )
    end,
  },
}
