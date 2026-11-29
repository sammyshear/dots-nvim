return {
  { "flammie/vim-finitestatemorphology" },
  { "dopefishh/vim-praat" },
  {
    "dpezto/chezmoi-template.nvim",
    lazy = false,
    ---@module 'chezmoi-template'
    ---@type chezmoi-template.Config
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      {
        "mason-org/mason.nvim",
        config = function()
          require("mason").setup()
          require("config.mason_tools")()
        end,
      },
      { "neovim/nvim-lspconfig" },
      { "saghen/blink.cmp" },
    },
    config = function()
      local servers = {
        "lua_ls",
        "bashls",
        "jsonls",
        "yamlls",
        "taplo",
        "marksman",
        "clangd",
        "neocmake",
        "dockerls",
        "docker_compose_language_service",
        "gopls",
        "nil_ls",
        "pyright",
        "ruff",
      }
      -- Advertise Blink capabilities before Mason enables servers.
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })
      vim.lsp.config("ruff", {
        on_attach = function(client)
          client.server_capabilities.hoverProvider = false
        end,
      })
      require("mason-lspconfig").setup({
        ensure_installed = servers,
        automatic_enable = servers,
      })
      vim.lsp.config("badness", {
        cmd = { "badness", "lsp" },
        filetypes = { "tex", "latex", "plaintex", "bib" },
        root_markers = { "badness.toml", ".git" },
      })
      vim.lsp.enable("badness")
      vim.lsp.enable("rust_analyzer")
    end,
  },
  {
    "smjonas/inc-rename.nvim",
    cmd = "IncRename",
    opts = {},
  },
  {
    "linux-cultist/venv-selector.nvim",
    ft = "python",
    cmd = "VenvSelect",
    keys = { { "<leader>cv", "<cmd>VenvSelect<cr>", ft = "python", desc = "Select VirtualEnv" } },
    opts = { options = { picker = "snacks", notify_user_on_venv_activation = true, override_notify = false } },
  },
  {
    "R-nvim/R.nvim",
    lazy = false,
    ---@type RConfigUserOpts
    opts = {
      R_app = "arf",
      R_cmd = "R",
      R_args = { "--quiet", "--no-save" },
      bracketed_paste = true,
      hl_term = false, -- Use arf's terminal colors.
      hook = {
        on_filetype = function()
          vim.keymap.set("n", "<Enter>", "<Plug>RDSendLine", { buffer = true, desc = "Send line and advance" })
          vim.keymap.set("x", "<Enter>", "<Plug>RSendSelection", { buffer = true, desc = "Send selection" })

          if vim.b.r_which_key_registered then
            return
          end

          require("which-key").add({
            buffer = vim.api.nvim_get_current_buf(),
            { "<localleader>", group = "R", mode = { "n", "x" } },
            { "<localleader>a", group = "File" },
            { "<localleader>b", group = "Marked block" },
            { "<localleader>c", group = "Chunks and formatting" },
            { "<localleader>f", group = "Functions", mode = { "n", "x" } },
            { "<localleader>g", group = "Navigation" },
            { "<localleader>i", group = "Packages" },
            { "<localleader>k", group = "Knit and render", mode = { "n", "x" } },
            { "<localleader>p", group = "Paragraph" },
            { "<localleader>q", group = "Quarto" },
            { "<localleader>r", group = "Session and objects", mode = { "n", "x" } },
            { "<localleader>s", group = "Send and source", mode = { "n", "x" } },
            { "<localleader>t", group = "Tabs", mode = { "n", "x" } },
          })
          vim.b.r_which_key_registered = true
        end,
      },
      pdfviewer = "",
    },
    config = function(_, opts)
      vim.g.rout_follow_colorscheme = true
      require("r").setup(opts)
      require("r.pdf.generic").open = vim.ui.open
    end,
  },
}
