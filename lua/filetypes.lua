---@class Filetypes
---@field javascript string[]
---@field setup fun(self: Filetypes)
local Filetypes = {
	javascript = {
		"typescript",
		"typescriptreact",
		"typescript.tsx",
		"javascript",
		"javascriptreact",
		"javascript.jsx",
		"jsx",
	},
}

function Filetypes:setup()
	vim.filetype.add({
		extension = {
			html = function(path, bufnr)
				if vim.fs.root(path, "angular.json") then return "htmlangular" end
				return require("vim.filetype.detect").html(path, bufnr)
			end,
			podspec = "ruby",
			tmux = "tmux",
			gitconfig = "gitconfig",
			pcss = "postcss",
			postcss = "postcss",
			hl = "hyprlang",
			just = "just",
			pg = "sql",
			templ = "templ",
		},
		filename = {
			[".env"] = "dotenv",
			["tmux.conf"] = "tmux",
			["tsconfig.json"] = "jsonc",
			[".eslintrc.json"] = "jsonc",
			[".yamlfmt"] = "yaml",
			[".sqlfluff"] = "toml",
			["Podfile"] = "ruby",
			["dot-zshrc"] = "zsh",
		},
		pattern = {
			[".*%.component%.html"] = "htmlangular",
			["%.env%.[%w_.-]+"] = "dotenv",
			["docker-compose.ya?ml"] = "yaml.docker-compose",
			[".*/hypr/.*.conf"] = "hyprlang",
			["hypr.*.conf"] = "hyprlang",
			[".?[jJ]ustfile"] = "just",
		},
	})

	vim.api.nvim_create_autocmd("FileType", {
		desc = "Use built-in syntax highlighting",
		group = vim.api.nvim_create_augroup("builtin-syntax", { clear = true }),
		pattern = require("nikero.config").builtin_syntax_filetypes,
		callback = function(args)
			vim.api.nvim_exec_autocmds("Syntax", { pattern = args.match, modeline = false })
		end,
	})

	local group = vim.api.nvim_create_augroup("close-with-q", { clear = true })
	vim.api.nvim_create_autocmd("FileType", {
		desc = "Close with <q>",
		group = group,
		pattern = {
			"PlenaryTestPopup",
			"checkhealth",
			"dbout",
			"gitsigns-blame",
			"grug-far",
			"help",
			"lspinfo",
			"neotest-output",
			"neotest-output-panel",
			"neotest-summary",
			"notify",
			"qf",
			"spectre_panel",
			"startuptime",
			"tsplayground",
		},
		callback = function(args)
			vim.bo[args.buf].buflisted = false

			if not vim.g.q_close_windows then vim.g.q_close_windows = {} end
			if vim.g.q_close_windows[args.buf] then return end

			vim.g.q_close_windows[args.buf] = true

			for _, map in ipairs(vim.api.nvim_buf_get_keymap(args.buf, "n")) do
				if map.lhs == "q" then return end
			end

			vim.schedule(function()
				Snacks.keymap.set("n", "q", function()
					Snacks.bufdelete.delete({ buf = args.buf, force = true })
					vim.cmd.close()
				end, { buf = args.buf, desc = "Quit buffer" })
			end)
		end,
	})

	vim.api.nvim_create_autocmd("BufDelete", {
		desc = "Clean up q_close_windows cache",
		group = group,
		callback = function(args)
			if vim.g.q_close_windows then vim.g.q_close_windows[args.buf] = nil end
		end,
	})
end

return Filetypes
