return {
	plugins = { 'https://github.com/nvim-treesitter/nvim-treesitter' },
	setup = function()
		local languages = {
			'c',
			'c3',
			'gdscript',
			'go',
			'lua',
			'rust',
			'sql',
			'typst',
			'zig',
		}

		require('nvim-treesitter').install(languages)

		vim.api.nvim_create_autocmd('FileType', {
			pattern = languages,
			callback = function()
				vim.treesitter.start()
				vim.bo.indentexpr = 'v:lua.require\'nvim-treesitter\'.indentexpr()'
			end,
		})
	end,
}
