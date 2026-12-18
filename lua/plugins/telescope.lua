return {
	"nvim-telescope/telescope.nvim",
	version = "*",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},

	config = function() 
		local telescope = require("telescope")
		telescope.setup({
			-- config
		})
		telescope.load_extension("fzf")
	end
}
