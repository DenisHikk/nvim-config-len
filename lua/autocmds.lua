local group = vim.api.nvim_create_augroup("GoFormatOnSave", { clear = true })

vim.api.nvim_create_autocmd("BufWritePre", {
	group = group,
	pattern = "*.go",
	callback = function (args)
		vim.lsp.buf.format({
			bufnr = args.buf,
			async = false,
			timeout_ms = 2000,
			filter = function(client)
				return client.name == "gopls"
			end
		})
	end,
	desc = "Format Go files with gopls on save"
})
