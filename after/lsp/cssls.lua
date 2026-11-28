---@type vim.lsp.Config | { settings?: lsp.cssls }
return {
	filetypes = { "scss", "less" },
	init_options = {
		provideFormatter = false,
	},
}
