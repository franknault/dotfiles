-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- UI
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true

-- Editing
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true
vim.opt.wrap = false

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Splits
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Quality of life
vim.opt.mouse = "a"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ 
    "git", 
    "clone", 
    "--filter=blob:none", 
    "https://github.com/folke/lazy.nvim.git", 
    "--branch=stable", 
    lazypath, 
  }) 
end

vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,

    config = function()
      require("catppuccin").setup({
        flavour = "mocha",

        integrations = {
          telescope = true,
          gitsigns = true,
          treesitter = true,
          native_lsp = {
            enabled = true,
          },
          cmp = true,
          snacks = true,
        },

        transparent_background = false,

        term_colors = true,

        styles = {
          comments = { "italic" },
          conditionals = { "italic" },
        },
      })

      vim.cmd.colorscheme("catppuccin")
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "go",
          "gomod",
          "gosum",
          "gowork",
          "lua",
          "vim",
          "vimdoc",
          "bash",
          "json",
          "yaml",
          "markdown",
        },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
  },
  {
    "saghen/blink.cmp",
    version = "1.*",
    opts = {
      keymap = {
        preset = "super-tab",
      },

      appearance = {
        nerd_font_variant = "mono",
      },

      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 300,
        },
        ghost_text = {
          enabled = true,
        },
      },

      signature = {
        enabled = true,
      },

      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
    },
  },
  {
    "stevearc/conform.nvim",

    opts = {
      formatters_by_ft = {
        go = { "goimports", "gofmt" },
        lua = { "stylua" }
      },

      format_on_save = {
        timeout_ms = 1000,
        lsp_fallback = true,
      },
    },
  },
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
        untracked = { text = "┆" },
      },

      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns

        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map("n", "]h", gs.next_hunk, "Next Git hunk")
        map("n", "[h", gs.prev_hunk, "Previous Git hunk")
        map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
        map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
        map("v", "<leader>hs", function()
          gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage selected hunk")
        map("v", "<leader>hr", function()
          gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset selected hunk")
        map("n", "<leader>hS", gs.stage_buffer, "Stage buffer")
        map("n", "<leader>hu", gs.undo_stage_hunk, "Undo stage hunk")
        map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
        map("n", "<leader>hb", function()
          gs.blame_line({ full = true })
        end, "Blame line")
        map("n", "<leader>hd", gs.diffthis, "Diff this")
      end,
    },
  },

  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      lazygit = {
        enabled = true,
      },
    },
    keys = {
      {
        "<leader>gg",
        function()
          require("snacks").lazygit()
        end,
        desc = "LazyGit",
      },
    },
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      {
        "<leader>e",
        "<cmd>Neotree toggle reveal<cr>",
        desc = "File explorer",
      },
    },
    opts = {
      filesystem = {
        follow_current_file = {
          enabled = true,
        },
        use_libuv_file_watcher = true,
      },
      window = {
        position = "left",
        width = 32,
      },
    },
  },
  {
    "christoomey/vim-tmux-navigator",
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",

    opts = {
      preset = "modern",

      delay = 300,

      expand = 1,

      notify = false,

      win = {
        border = "rounded",
        padding = { 1, 2 },
        title = true,
        title_pos = "center",
      },

      layout = {
        width = {
          min = 24,
        },
        spacing = 4,
      },

      icons = {
        mappings = true,
        keys = {},
      },

      spec = {
        -- =========================
        -- FIND
        -- =========================

        {
          "<leader>f",
          group = "󰍉 Find",
          icon = "󰍉",
        },

        {
          "<leader>ff",
          desc = "Find files in project",
        },

        {
          "<leader>fg",
          desc = "Live grep project",
        },

        {
          "<leader>fb",
          desc = "Open buffers",
        },

        {
          "<leader>fh",
          desc = "Help tags",
        },

        -- =========================
        -- GIT
        -- =========================

        {
          "<leader>g",
          group = "󰊢 Git",
          icon = "󰊢",
        },

        {
          "<leader>gg",
          desc = "Open LazyGit",
        },

        -- =========================
        -- HUNKS
        -- =========================

        {
          "<leader>h",
          group = "󰓒 Hunks",
          icon = "󰓒",
        },

        {
          "<leader>hs",
          desc = "Stage hunk",
        },

        {
          "<leader>hr",
          desc = "Reset hunk",
        },

        {
          "<leader>hp",
          desc = "Preview hunk",
        },

        {
          "<leader>hb",
          desc = "Git blame line",
        },

        -- =========================
        -- LSP
        -- =========================

        {
          "<leader>l",
          group = "󰒋 LSP",
          icon = "󰒋",
        },

        {
          "<leader>lr",
          desc = "Rename symbol",
        },

        {
          "<leader>la",
          desc = "Code actions",
        },

        -- =========================
        -- DIAGNOSTICS
        -- =========================

        {
          "<leader>d",
          group = "󰅚 Diagnostics",
          icon = "󰅚",
        },

        -- =========================
        -- FORMAT
        -- =========================

        {
          "<leader>c",
          group = "󰘦 Code",
          icon = "󰘦",
        },

        {
          "<leader>cf",
          desc = "Format buffer",
        },

        -- =========================
        -- EXPLORER
        -- =========================

        {
          "<leader>e",
          desc = "Toggle explorer",
        },
        {
          "<leader>x",
          group = "󰅚 Diagnostics",
          icon = "󰅚",
        },
        {
          "<leader>c",
          group = "󰘦 Code",
          icon = "󰘦",
        },
        {
          "<leader>xx",
          desc = "Workspace diagnostics",
        },
        {
          "<leader>xX",
          desc = "Buffer diagnostics",
        },
        {
          "<leader>xq",
          desc = "Quickfix list",
        },
        {
          "<leader>xl",
          desc = "Location list",
        },
        {
          "<leader>cs",
          desc = "Document symbols",
        },
        {
          "<leader>cl",
          desc = "LSP definitions/references",
        },
      },
    },
  },
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-neotest/neotest-go",
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-go"),
        },
      })
    end,
    keys = {
      {
        "<leader>tn",
        function()
          require("neotest").run.run()
        end,
        desc = "Run nearest test",
      },
      {
        "<leader>tf",
        function()
          require("neotest").run.run(vim.fn.expand("%"))
        end,
        desc = "Run file tests",
      },
      {
        "<leader>ts",
        function()
          require("neotest").summary.toggle()
        end,
        desc = "Toggle test summary",
      },
      {
        "<leader>to",
        function()
          require("neotest").output.open({ enter = true })
        end,
        desc = "Open test output",
      },
      {
        "<leader>tO",
        function()
          require("neotest").output_panel.toggle()
        end,
        desc = "Toggle test output panel",
      },
    },
  },
  {
    "folke/trouble.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    cmd = "Trouble",
    opts = {},
    keys = {
      {
        "<leader>xx",
        "<cmd>Trouble diagnostics toggle<cr>",
        desc = "Workspace diagnostics",
      },
      {
        "<leader>xX",
        "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
        desc = "Buffer diagnostics",
      },
      {
        "<leader>cs",
        "<cmd>Trouble symbols toggle focus=false<cr>",
        desc = "Document symbols",
      },
      {
        "<leader>cl",
        "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
        desc = "LSP definitions/references",
      },
      {
        "<leader>xq",
        "<cmd>Trouble qflist toggle<cr>",
        desc = "Quickfix list",
      },
      {
        "<leader>xl",
        "<cmd>Trouble loclist toggle<cr>",
        desc = "Location list",
      },
    },
  },
})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})

vim.lsp.enable("gopls")

vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
vim.keymap.set("n", "<leader>ln", vim.lsp.buf.rename, { desc = "Rename symbol" })
vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, { desc = "Code action" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

local telescope = require("telescope.builtin")

vim.keymap.set("n", "gd", telescope.lsp_definitions, { desc = "LSP definitions" })
vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "LSP declaration" })
vim.keymap.set("n", "gi", telescope.lsp_implementations, { desc = "LSP implementations" })
vim.keymap.set("n", "gt", telescope.lsp_type_definitions, { desc = "LSP type definitions" })
vim.keymap.set("n", "gr", telescope.lsp_references, { desc = "LSP references" })
vim.keymap.set("n", "<leader>ds", telescope.lsp_document_symbols, { desc = "Document symbols" })
vim.keymap.set("n", "<leader>ws", telescope.lsp_dynamic_workspace_symbols, { desc = "Workspace symbols" })

vim.diagnostic.open_float()
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line diagnostic" })

vim.keymap.set("n", "<leader>cf", function()
  require("conform").format({
    async = true,
    lsp_fallback = true,
  })
end, { desc = "Format buffer" })


