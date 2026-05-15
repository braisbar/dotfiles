local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	"neovim/nvim-lspconfig",
	"williamboman/mason.nvim",
	"williamboman/mason-lspconfig.nvim",
	"hrsh7th/nvim-cmp",
	"hrsh7th/cmp-nvim-lsp",
	"hrsh7th/cmp-buffer",
	"hrsh7th/cmp-path",
	"stevearc/conform.nvim",
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter.config").setup({
				ensure_installed = { "lua", "python", "java", "json", "bash", "fish", "c", "cpp" },
				highlight = { enable = true },
				auto_install = true,
			})
		end,
	},
	"nvim-telescope/telescope.nvim",
	"nvim-lua/plenary.nvim",
	"nvim-tree/nvim-tree.lua",
	"nvim-tree/nvim-web-devicons",
})
require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = { "jsonls", "lua_ls", "pyright", "bashls", "clangd", "fish_lsp", "java_language_server" },
})

vim.lsp.config("jsonls", {})
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			workspace = {
				checkThirdParty = false,
				library = vim.api.nvim_get_runtime_file("", true),
			},
			diagnostics = {
				globals = { "vim" },
			},
		},
	},
})
vim.lsp.config("pyright", {})
vim.lsp.config("bashls", {})
vim.lsp.config("clangd", {})
vim.lsp.config("fish_lsp", {})
vim.lsp.config("java_language_server", {})
vim.lsp.enable({ "jsonls", "lua_ls", "pyright", "bashls", "clangd", "fish_lsp", "java_language_server" })

local cmp = require("cmp")
cmp.setup({
	mapping = cmp.mapping.preset.insert({
		["<Tab>"] = cmp.mapping.select_next_item(),
		["<S-Tab>"] = cmp.mapping.select_prev_item(),
		["<CR>"] = cmp.mapping.confirm({ select = true }),
		["<C-Space>"] = cmp.mapping.complete(),
	}),
	sources = cmp.config.sources({
		{ name = "nvim_lsp" },
		{ name = "buffer" },
		{ name = "path" },
	}),
})
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "black" },
		java = { "google-java-format" },
		json = { "prettier" },
		sh = { "shfmt" },
		fish = { "fish_indent" },
		c = { "clang-format" },
		cpp = { "clang-format" },
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_fallback = true,
	},
})
require("telescope").setup({})

require("nvim-tree").setup({})

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
vim.keymap.set("n", "<leader>fb", builtin.buffers, {})

vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", {})
vim.opt.tabstop = 4
