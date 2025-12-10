return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("lualine").setup({
			options = {
				component_separators = "",
				section_separators = { left = "", right = "" },
			},
			sections = {
				lualine_a = { {
					"mode",
					fmt = function(str)
						return str:sub(1, 1)
					end,
					right_padding = 2
				} },
				lualine_b = {
					{
						"filename",
						fmt = function(name) return name:sub(1, 15) end,
					},
					{
						"branch",
						fmt = function(name) return name:sub(1, 10) end,
					}
				},
				lualine_c = {
					'%=',
					function()
						local hour = tonumber(os.date("%H"))
						local icon = (hour >= 6 and hour < 18) and "󰖨" or "󰽥" -- sun / moon
						return icon .. "  " .. os.date("%I:%M %p")
					end,
				},
				lualine_x = { {
					function()
						local clients = vim.lsp.get_active_clients({ bufnr = 0 })
						return next(clients) and "" or "󰋔"
					end,
					color = function()
						return vim.lsp.get_active_clients({ bufnr = 0 })[1]
								and { fg = "#a6e3a1" } -- green-ish
								or { fg = "#f38ba8" } -- red-ish
					end,
				} },
				lualine_y = { "filetype", "progress" },
				lualine_z = { { "location", left_padding = 2 } },
			},
			inactive_sections = {
				lualine_a = { "filename" },
				lualine_z = { "location" },
			},
		})
	end,
}
