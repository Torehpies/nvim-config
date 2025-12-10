-- lua/plugins/flutter-tools.lua
return {
  {
    "nvim-flutter/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim", -- optional, for vim.ui.select
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      require("flutter-tools").setup {
        -- 🔹 Explicit path to Flutter (Windows-safe)
        flutter_path = "C:\\Users\\Salupado\\workspace\\flutter-app\\flutter\\bin\\flutter.bat",

        lsp = {
					flags = {
						allow_incremental_sync = false,
					},
          capabilities = capabilities,
          on_attach = function(_, bufnr)
            local opts = { buffer = bufnr }
            vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
            vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, opts)
            vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, opts)
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
          end,

          -- 🔹 Dart analysis settings (prevents didChange spam / crashes)
          settings = {
            dart = {
              completeFunctionCalls = true,
              showTodos = true,
              updateImportsOnRename = true,
              analysisExcludedFolders = {
                "C:\\Users\\Salupado\\workspace\\flutter-app\\flutter\\.pub-cache",
                "C:\\Users\\Salupado\\workspace\\flutter-app\\flutter\\bin\\cache",
                "C:\\Users\\Salupado\\workspace\\flutter-app\\flutter\\packages",
                "C:\\Users\\Salupado\\workspace\\flutter-app\\flutter\\examples",
              },
            },
          },
        },
      }
    end,
  },
}

