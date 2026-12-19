return {
	"lewis6991/gitsigns.nvim",
	opts = {
		attach_to_untracked = true,
		signs = {
			add          = { text = '┃' },
			change       = { text = '┃' },
			delete       = { text = '_' },
			topdelete    = { text = '‾' },
			changedelete = { text = '~' },
			untracked    = { text = '┆' },
		}
	}
}
