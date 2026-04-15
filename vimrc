syntax on
filetype plugin indent on
set termguicolors
set relativenumber
set ruler
set background=dark
set clipboard=unnamed
set tabstop=4
set shiftwidth=4
set expandtab
set softtabstop=4

" ========================================
" NEOVIM ONLY: PLUGINS & MODERN COLORS
" ========================================
if has('nvim')
    " 1. Start the Plugin Manager
    call plug#begin('~/.local/share/nvim/plugged')
    
    " 2. Plugins
    Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
    Plug 'folke/tokyonight.nvim'
    Plug 'nvim-tree/nvim-web-devicons'
    Plug 'nvim-tree/nvim-tree.lua'   
    " --- LSP & Autocomplete ---
    Plug 'williamboman/mason.nvim'
    Plug 'williamboman/mason-lspconfig.nvim'
    Plug 'neovim/nvim-lspconfig'
    Plug 'hrsh7th/nvim-cmp'
    Plug 'hrsh7th/cmp-nvim-lsp'
    Plug 'L3MON4D3/LuaSnip'

    " 3. End Plugin Manager
    call plug#end()

    " --- VIMSCRIPT SETTINGS (Outside Lua) ---
    colorscheme tokyonight
    nnoremap <C-n> :NvimTreeToggle<CR>

    " --- LUA SETTINGS (Inside Lua block) ---
    lua << EOF
    -- disable netrw
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1

    -- setup nvim-tree
    require("nvim-tree").setup()

    -- setup treesitter
    local status_ok, treesitter = pcall(require, "nvim-treesitter.configs")
    if status_ok then
      treesitter.setup {
        ensure_installed = { "javascript", "python", "html", "css", "c", "lua", "vim", "vimdoc" },
        sync_install = false,
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
      }
    end

    -- Autocomplete Configuration
    -- 1. Setup Mason (The plugin installer)
    require("mason").setup()
    require("mason-lspconfig").setup({
        -- Tell Mason to ensure the JS and Python engines are downloaded
        ensure_installed = { "ts_ls", "pyright" }
    })

    -- 2. Setup the Autocomplete Menu
    local cmp = require('cmp')
    cmp.setup({
        snippet = {
            expand = function(args)
                require('luasnip').lsp_expand(args.body)
            end,
        },
        mapping = cmp.mapping.preset.insert({
            ['<C-Space>'] = cmp.mapping.complete(), -- Manually trigger autocomplete
            ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Press Enter to select
            ['<Tab>'] = cmp.mapping.select_next_item(), -- Tab to go down
            ['<S-Tab>'] = cmp.mapping.select_prev_item(), -- Shift+Tab to go up
        }),
        sources = cmp.config.sources({
            { name = 'nvim_lsp' }, -- Get suggestions from the Language Server
        })
    })

    -- 3. Connect the LSPs to the Editor (The Neovim 0.11+ Native Way)
    local capabilities = require('cmp_nvim_lsp').default_capabilities()

    -- Explicitly configure and enable Python
    vim.lsp.config('pyright', { capabilities = capabilities })
    vim.lsp.enable('pyright')

    -- Explicitly configure and enable JavaScript/TypeScript
    vim.lsp.config('ts_ls', { capabilities = capabilities })
    vim.lsp.enable('ts_ls')

EOF
endif
