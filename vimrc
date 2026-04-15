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
EOF
endif
