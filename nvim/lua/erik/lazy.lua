-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Handle SSL certificate verification issues for pip under proxy/VPN networks (e.g. for python-lsp-server)
vim.env.PIP_TRUSTED_HOST = "pypi.org pypi.python.org files.pythonhosted.org"

-- Setup lazy.nvim with the translated plugin specs
require("lazy").setup({
  {
    'nvim-telescope/telescope.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' }
  },

  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000, -- Load this first as it is our colorscheme
  },

  "justinmk/vim-sneak",

  "nvim-tree/nvim-tree.lua",

  "nvim-tree/nvim-web-devicons",

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>a", group = "Actions" },
        { "<leader>e", group = "Errors" },
        { "<leader>f", group = "Files" },
        { "<leader>g", group = "Git" },
        { "<leader>h", group = "Harpoon" },
        { "<leader>o", group = "Open panels" },
        { "<leader>r", group = "Refactors" },
        { "<leader>s", group = "Search" },
        { "<leader>w", group = "Windows" },
      },
    },
  },

  "tommcdo/vim-exchange",

  "vim-scripts/argtextobj.vim",

  "tpope/vim-fugitive",

  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require('gitsigns').setup({
        on_attach = function(bufnr)
          local gitsigns = require('gitsigns')
          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Navigate git changes (hunks)
          map('n', ']c', function()
            if vim.wo.diff then
              vim.cmd.normal({ ']c', bang = true })
            else
              gitsigns.nav_hunk('next')
            end
          end, { desc = "Next git change" })

          map('n', '[c', function()
            if vim.wo.diff then
              vim.cmd.normal({ '[c', bang = true })
            else
              gitsigns.nav_hunk('prev')
            end
          end, { desc = "Previous git change" })

          map('n', '<leader>gn', function() gitsigns.nav_hunk('next') end, { desc = "Next git change" })
          map('n', '<leader>gN', function() gitsigns.nav_hunk('prev') end, { desc = "Previous git change" })
          map('n', '<leader>gh', gitsigns.preview_hunk, { desc = "Preview git hunk" })
          map('n', '<leader>gB', gitsigns.blame_line, { desc = "Git blame line" })
          map('n', '<leader>gr', gitsigns.reset_hunk, { desc = "Reset git hunk" })
        end,
      })
    end
  },

  {
    "RRethy/vim-illuminate",
    config = function()
      require('illuminate').configure({
        under_cursor = true,
      })
    end
  },

  {
    "kylechui/nvim-surround",
    version = "*",
    config = function()
      require("nvim-surround").setup({})
    end
  },

  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' }
  },

  {
    'VonHeikemen/fine-cmdline.nvim',
    dependencies = { 'MunifTanjim/nui.nvim' }
  },

  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate'
  },

  "mbbill/undotree",

  {
    "Pocco81/auto-save.nvim",
    config = function()
      require("auto-save").setup({})
    end,
  },

  "williamboman/mason.nvim",

  "williamboman/mason-lspconfig.nvim",

  -- LSP Support
  'neovim/nvim-lspconfig',

  -- Autocompletion
  {
    'hrsh7th/nvim-cmp',
    dependencies = {
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-nvim-lua',
      'L3MON4D3/LuaSnip',
    }
  },

  "nvim-lua/plenary.nvim",

  {
    'nvim-telescope/telescope-ui-select.nvim'
  },

  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" }
  },

  {
    'nvim-treesitter/nvim-treesitter-context',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
      require('treesitter-context').setup {
        enable = true,
        max_lines = 0,
        min_window_height = 0,
        line_numbers = true,
        multiline_threshold = 20,
        trim_scope = 'outer',
        mode = 'cursor',
        separator = '-',
        zindex = 20,
        on_attach = nil,
      }
    end
  },

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopairs").setup({})
    end
  },

  {
    name = "jira-links",
    dir = "~/devel/personal/jira-links",
    ft = { "markdown" },
    config = function()
      require("jira-links").setup({
        base_url = "https://osttra.atlassian.net/browse/",
      })
    end,
  }
})
