-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'

  use {
	  'nvim-telescope/telescope.nvim', tag = '0.1.8',
	-- or                            , branch = '0.1.x',
	requires = { {'nvim-lua/plenary.nvim'} }
  }

  use({
	  'rose-pine/neovim',
	  as = 'rose-pine',
  })
  use('nvim-treesitter/nvim-treesitter', {run = ':TSUpdate'})
  use('nvim-treesitter/playground')
  use({ "windwp/nvim-ts-autotag" }) --[[ auto tagging for html ]]
  use('theprimeagen/harpoon')
  use('mbbill/undotree')
  use('tpope/vim-fugitive')
  use("windwp/nvim-autopairs") --[[ adds pair of symbols, like {} ]]
  use("numToStr/Comment.nvim") --[[ easy comment ]]
  use("kylechui/nvim-surround") --[[ change/delete/add quotes/tags fast ]]
  use("folke/which-key.nvim") --[[ shows key mapping ]]

  use({ "stevearc/oil.nvim" }) --[[ Edits the filesystem like a buffer ]]
  use({ "nvim-tree/nvim-web-devicons" })

  use({ "stevearc/conform.nvim" }) --[[ formatting  ]]

  use({ "folke/trouble.nvim", requires = "nvim-tree/nvim-web-devicons" }) --[[ Diagnostic for files ]]

 use {
 'VonHeikemen/lsp-zero.nvim',
 requires = {
   -- LSP Support
   {'neovim/nvim-lspconfig'},
   {'williamboman/mason.nvim'},
   {'williamboman/mason-lspconfig.nvim'},

   -- Autocompletion
   {'hrsh7th/nvim-cmp'},
   {'hrsh7th/cmp-buffer'},
   {'hrsh7th/cmp-path'},
   {'saadparwaiz1/cmp_luasnip'},
   {'hrsh7th/cmp-nvim-lsp'},
   {'hrsh7th/cmp-nvim-lua'},

   -- Snippets
   {'L3MON4D3/LuaSnip'},
   {'rafamadriz/friendly-snippets'},
  }
}

end)
