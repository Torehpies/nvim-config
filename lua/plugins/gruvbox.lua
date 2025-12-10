return {
	"scottmckendry/cyberdream.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("cyberdream").setup({
		})
		vim.cmd.colorscheme "cyberdream"
		-- Add a custom keybinding to toggle the colorscheme gf
		vim.api.nvim_set_keymap("n", "<leader>tt", ":CyberdreamToggleMode<CR>", { noremap = true, silent = true })
		-- The event data property will contain a string with either "default" or "light" respectively
		vim.api.nvim_create_autocmd("User", {
			pattern = "CyberdreamToggleMode",
			callback = function(event)
				-- Your custom code here!
				-- For example, notify the user that the colorscheme has been toggled
				print("Switched to " .. event.data .. " mode!")
			end,
		})
	end,
	--[[
	"catppuccin/nvim",
	name = "catppuccin",
	lazy = false,
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "frappe",
			transparent_background = true,
			float = {
				transparent = true,
				solid = true
			},
--			dim_inactive = {
--				enabled = true,
--			}
		})
		vim.cmd.colorscheme "catppuccin-frappe"
	end,
	"rebelot/kanagawa.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("kanagawa").setup({
      compile = false,
      undercurl = true,
      commentStyle = { italic = true },
      functionStyle = {},
      keywordStyle = { italic = true },
      statementStyle = { bold = true },
      typeStyle = {},
      transparent = true,
      dimInactive = false,
      terminalColors = true,
      colors = {
        palette = {},
        theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
      },
      overrides = function(colors)
        return {}
      end,
      theme = "dragon", -- default theme
      background = {
        dark = "dragon",
        light = "lotus"
      },
    })

    -- finally load colorscheme
    vim.cmd("colorscheme kanagawa")
	end,

	"sainnhe/gruvbox-material",
	lazy = false,
	priority = 1000,
	config = function()
		-- Optionally configure and load the colorscheme
		-- directly inside the plugin declaration.
		vim.g.gruvbox_material_enable_italic = true
		vim.o.background = "light"
		vim.cmd.colorscheme("gruvbox-material")
	end,

	'morhetz/gruvbox',
	lazy = false,
	priority = 1000,
		config = function()
			-- Optionally configure and load the colorscheme
			-- directly inside the plugin declaration.
			vim.g.gruvbox_material_enable_italic = true
			vim.o.background = "light"
			vim.cmd.colorscheme('gruvbox')
		end
	--[[
	"rose-pine/neovim",
	lazy = false,
	priority = 1000,
	config = function()
		require("rose-pine").setup({
			variant = "main", -- auto, main, moon, or dawn
			dark_variant = "main", -- main, moon, or dawn
			dim_inactive_windows = false,
			extend_background_behind_borders = false,

			enable = {
				terminal = false,
				legacy_highlights = true, -- Improve compatibility for previous versions of Neovim
				migrations = true, -- Handle deprecated options automatically
			},
			styles = {
				bold = true,
				italic = true,
				transparency = false,
			},
		})
		-- Optionally configure and load the colorscheme
		-- directly inside the plugin declaration.
		vim.g.gruvbox_material_enable_italic = true
		vim.cmd.colorscheme("rose-pine-main")
	end,
	]]
}
