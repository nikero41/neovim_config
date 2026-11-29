---@type vim.lsp.Config
return {
	settings = {},
	on_attach = function(client)
		-- Keep hover ownership with basedpyright when both servers are attached.
		client.server_capabilities.hoverProvider = false
	end,
}
