---@type LazySpec
return {
	"nmassardot/nvim-preview-svg",
	cmd = "PreviewSvg",
	keys = {
		{ "<leader>sv", "<cmd>PreviewSvg<cr>", desc = "Preview SVG in browser" },
	},
	opts = {
		-- Any browser name that `open -na` accepts.
		browser = "Brave Browser",

		-- `--args` is required on BigSur and older only; newer macOS chokes on it.
		args = false,
	},
	config = function(_, opts)
		require("nvim-preview-svg").setup(opts)
	end,
}
