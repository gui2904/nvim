-- Reserve a space in the gutter (prevents UI shift)
vim.opt.signcolumn = "yes"

-- Add cmp capabilities to ALL servers (must happen before server setup)
local lspconfig_defaults = require("lspconfig").util.default_config
lspconfig_defaults.capabilities = vim.tbl_deep_extend(
  "force",
  lspconfig_defaults.capabilities,
  require("cmp_nvim_lsp").default_capabilities()
)

-- LSP keymaps when a server attaches
vim.api.nvim_create_autocmd("LspAttach", {
  desc = "LSP keymaps",
  callback = function(event)
    local opts = { buffer = event.buf }

    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, opts)
    vim.keymap.set({ "n", "x" }, "<F3>", function()
      vim.lsp.buf.format({ async = true })
    end, opts)
    vim.keymap.set("n", "<F4>", vim.lsp.buf.code_action, opts)
  end,
})

-- Mason
require("mason").setup({})

require("mason-lspconfig").setup({
  ensure_installed = {
    "html",
    "cssls",
    "ts_ls",
    "pyright",
    "lua_ls", -- highly recommended for editing your nvim config
  },
  handlers = {
    function(server_name)
      require("lspconfig")[server_name].setup({})
    end,

    -- Optional: make lua_ls stop warning about `vim`
    lua_ls = function()
      require("lspconfig").lua_ls.setup({
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
          },
        },
      })
    end,
  },
})
