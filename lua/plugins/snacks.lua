return {
	"folke/snacks.nvim",
	opts = {
		picker = {
			sources = {
				files = {
					hidden = true,
					ignored = true, -- Shows git-ignored files like .env
				},
			},
		},
	},
}
