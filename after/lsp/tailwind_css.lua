local server = vim.fn.stdpath("data")
	.. "/mason/packages/tailwindcss-language-server"
	.. "/node_modules/@tailwindcss/language-server/bin/css-language-server"

---@type vim.lsp.Config
return {
	cmd = { server, "--stdio" },
	filetypes = { "css" },
	root_markers = { "package.json", ".git" },
}
