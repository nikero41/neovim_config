---@type LazySpec
return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			{
				"neovim/nvim-lspconfig",
				config = function()
					local extra_filetypes = {
						html = { "templ" },
						emmet_language_server = { "templ" },
						tailwindcss = { "templ", "rust" },
					}

					vim
						.iter(extra_filetypes)
						:filter(function(server) return not not vim.lsp.config[server] end)
						:each(function(server, extra)
							local config = vim.lsp.config[server] or {}
							local filetypes = vim.deepcopy(config.filetypes or {})
							vim.lsp.config(server, {
								filetypes = vim.list.unique(vim.list_extend(filetypes, extra)),
							})
						end)
				end,
			},
		},
		---@module "mason-lspconfig"
		---@type MasonLspconfigSettings
		opts = {
			automatic_enable = {
				exclude = { "rust_analyzer" },
			},
		},
	},
	{
		"mrjones2014/codesettings.nvim",
		lazy = false, -- this plugin since it already lazy loads
		---@type CodesettingsConfigOverrides
		opts = {
			loader_extensions = {
				"codesettings.extensions.vscode",
				"codesettings.extensions.env",
				"codesettings.extensions.neoconf",
			},
		},
	},
	{
		"mason-org/mason.nvim",
		cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUninstallAll", "MasonLog" },
		build = ":MasonUpdate",
		---@module "mason"
		---@type MasonSettings
		opts = {
			firewall = { enabled = true },
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			},
			ui = {
				border = vim.o.winborder,
				icons = {
					package_installed = require("icons").status.check,
					package_pending = require("icons").status.working .. " ",
					package_uninstalled = require("icons").tools.package,
				},
			},
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		cmd = {
			"MasonToolsInstall",
			"MasonToolsInstallSync",
			"MasonToolsUpdate",
			"MasonToolsUpdateSync",
			"MasonToolsClean",
		},
		---@type MasonToolInstallerSettings
		opts = {
			run_on_start = true,
			auto_update = true,
			ensure_installed = {
				"astro-language-server",

				-- Angular
				"angular-language-server",

				-- Shell
				"shuck",
				"shellcheck",
				"shfmt",
				"bash-debug-adapter",

				"buf",

				-- C/C++
				"clangd",
				"clang-format",

				-- C#
				"roslyn",
				"csharpier",
				"netcoredbg",

				-- Docker
				"docker-language-server",
				"hadolint",

				"dotenv-linter",

				-- GitHub Actions
				"actionlint",
				"gh-actions-language-server",

				-- Go
				"delve",
				"gopls",
				"gomodifytags",
				"gotests",
				"iferr",
				"impl",
				"goimports",
				"golangci-lint",
				"golines",
				"templ",
				"prettier", -- for templ

				-- Gradle
				"gradle-language-server",
				"npm-groovy-lint",

				"graphql-language-service-cli",

				-- HTML - CSS
				"html-lsp",
				"css-lsp",
				"emmet-language-server",
				"stylelint",

				-- hyprland
				"hyprls",

				-- json
				"json-lsp",
				"jsonlint",

				"just-lsp",

				-- Lua
				"lua-language-server",
				"stylua",
				"selene",

				"checkmake",

				-- Markdown
				"rumdl",

				-- nginx
				"nginx-config-formatter",
				"nginx-language-server",

				-- Python
				"debugpy",
				"basedpyright",
				"ruff",
				"mypy",

				"rust-analyzer",
				"codelldb", -- and C

				-- SQL
				"sqlfluff",
				{ "sqls", version = "v0.2.27" },

				"tailwindcss-language-server",
				"taplo",

				-- Typescript
				"js-debug-adapter",
				"tsc",
				"eslint_d",
				"prettierd",
				"oxfmt",
				"oxlint",
				"prisma-language-server",

				-- XML
				"lemminx",

				-- YAML
				"yamllint",
				"yaml-language-server",

				"typos-lsp",
				"tree-sitter-cli",
			},
		},
	},
}
