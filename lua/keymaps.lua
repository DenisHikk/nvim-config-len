-- vim.keymap.set("n", "<leader>Ex", vim.cmd.Ex)


-- Telescope keymap
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Buffer" })

-- Nvim-tree keymap
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Open/Close tree" })

-- LspAttach
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear  = true }),
	callback = function (ev)
		local map = function (lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
		end
		map("gd", vim.lsp.buf.definition, "Go to definition")
		map("gD", vim.lsp.buf.declaration, "Go to declaration")
		map("<leader>ld", "<cmd>Telescope lsp_definitions<CR>", "Definitions (Telescope)")
		map("<leader>lr", "<cmd>Telescope lsp_references<CR>", "References (Telescope)")
		map("<leader>ls", "<cmd>Telescope lsp_document_symbols<CR>", "Document symbols")
		map("K", vim.lsp.buf.hover, "Hover")

		-- Inlay hints
		vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
		map("<leader>jh", function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
		end, "Toggle inlay hints")
	end,
})

-- Diagnostic
vim.keymap.set("n", "]d", function ()
	vim.diagnostic.jump({
		count = 1,
		float = true
	})
end, { desc = "Next diagnostic" })

vim.keymap.set("n", "[d", function ()
	vim.diagnostic.jump({
		count = -1,
		float = true
	})
end, { desc = "Prev diagnostic" })
