" Some machines set XDG_DATA_HOME to a dir under /tmp, so nvim stops looking in
" ~/.local/share/nvim and can't find vim-plug ("E117: Unknown function:
" plug#begin"). Only on those machines, add ~/.local/share/nvim/site back.
if stdpath('data') =~# '^/tmp/'
  let g:pinned_site_dir = expand('~/.local/share/nvim/site')
  execute 'set runtimepath^=' . fnameescape(g:pinned_site_dir)
endif

call plug#begin("~/.vim/plugged")
  Plug 'airblade/vim-gitgutter'
  Plug 'christoomey/vim-tmux-navigator'
  Plug 'lukas-reineke/indent-blankline.nvim'
  Plug 'Glench/Vim-Jinja2-Syntax' " Make Jinja and Nunjucks pretty
  Plug 'scrooloose/nerdcommenter'
  Plug 'scrooloose/nerdtree'
  Plug 'Xuyuanp/nerdtree-git-plugin'
  Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
  Plug 'ryanoasis/vim-devicons'
  Plug 'mattn/emmet-vim' " HTML niceness
  Plug 'nyoom-engineering/oxocarbon.nvim'
  Plug 'HerringtonDarkholme/yats.vim' " TS Syntax
  Plug 'nvim-treesitter/nvim-treesitter', {'branch': 'main', 'do': ':TSUpdate'}
  Plug 'folke/snacks.nvim'
  Plug 'neovim/nvim-lspconfig' " Server definitions for the built-in vim.lsp.config
call plug#end()

" Leader is <Space> (used by the snacks picker maps below)
let mapleader = " "
let maplocalleader = " "
" How long to wait for the next key in a mapping sequence. Default 1000ms makes
" leader maps feel sluggish; drop this further if 500 still lags.
set timeoutlen=500

if (has("termguicolors"))
  set termguicolors
endif
syntax enable
set background=dark
colorscheme oxocarbon

" Enable line numbers
let NERDTreeShowLineNumbers=1
" Make sure relative line numbers are used
autocmd FileType nerdtree setlocal relativenumber
" If Vim is opened without arguments, open NERDTree
autocmd VimEnter * if !argc() | NERDTree | endif
let g:NERDTreeWinSize=50 " Width of NERDTree pane
let g:NERDTreeShowHidden = 1
let g:NERDTreeMinimalUI = 1
let g:NERDTreeIgnore = ['\.DS_Store', '\.class', '\.out']
let g:NERDTreeStatusline = ''
" Toggle
nnoremap <silent> <C-n> :NERDTreeToggle<CR>
" Arbitarily using '%%' for commenting out (added keybinding in alacritty.yml
" to convert Command + / to '%%')
vmap %% <plug>NERDCommenterToggle
nmap %% <plug>NERDCommenterToggle

" Never conceal anything. indentLine used to force conceallevel=2 to draw its
" indent guides, which hid quotes/backticks in JSON and markdown; it's been
" replaced by indent-blankline, which uses virtual text instead.
set conceallevel=0

" if hidden is not set, TextEdit might fail.
set hidden

" =============================================================================
" # Editor settings
" =============================================================================
set encoding=UTF-8
set clipboard=unnamed " Use system clipboard for yank/paste

" j/k will move virtual lines (lines that wrap)
noremap <silent> <expr> j (v:count == 0 ? 'gj' : 'j')
noremap <silent> <expr> k (v:count == 0 ? 'gk' : 'k')

" This setting makes search case-insensitive when all characters in the string
" being searched are lowercase. However, the search becomes case-sensitive if
" it contains any capital letters. This makes searching more convenient.
set ignorecase
set smartcase
set hls " highlight search
set hlsearch " Will stop highlighting current search 'hits' when another search is performed.

set nojoinspaces " suppress inserting two spaces between sentences
set expandtab " convert tabs to spaces
set shiftwidth=2 " One tab is now 2 spaces.
set shiftround " Always round up to the nearest tab.
set tabstop=2 " This one is also needed to achieve the desired effect.
set softtabstop=2 " Enables easy removal of an indentation level.

set mouse=a " Use mouse when absolutely needed

" Try to prevent bad habits like using the arrow keys for movement. This is
" not the only possible bad habit. For example, holding down the h/j/k/l keys
" for movement, rather than using more efficient movement commands, is also a
" bad habit. The former is enforceable through a .vimrc, while we don't know
" how to prevent the latter.
" Do this in normal mode...
nnoremap <Left>  :echoe "Use h"<CR>
nnoremap <Right> :echoe "Use l"<CR>
nnoremap <Up>    :echoe "Use k"<CR>
nnoremap <Down>  :echoe "Use j"<CR>
" ...and in insert mode
inoremap <Left>  <ESC>:echoe "Use h"<CR>
inoremap <Right> <ESC>:echoe "Use l"<CR>
inoremap <Up>    <ESC>:echoe "Use k"<CR>
inoremap <Down>  <ESC>:echoe "Use j"<CR>

" =============================================================================
" # GUI settings
" =============================================================================
" Show line numbers.
set number

" This enables relative line numbering mode. With both number and
" relativenumber enabled, the current line shows the true line number, while
" all other lines (above and below) are numbered relative to the current line.
" This is useful because you can tell, at a glance, what count is needed to
" jump up or down to a particular line, by {count}k to go up or {count}j to go
" down.
set relativenumber

" always show signcolumns
set signcolumn=yes

" Change character for indent line
let g:indentLine_char_list = ['|', '¦', '┆', '┊']

" =============================================================================
" # Treesitter configuration
" =============================================================================
" FOLDING USAGE:
" - za: Toggle fold under cursor
" - zM: Close all folds
" - zR: Open all folds
" - zc: Close current fold
" - zo: Open current fold
" - zj/zk: Jump to next/previous fold
" - zx: Update folds
" - [z/]z: Jump to start/end of current fold
"
" TROUBLESHOOTING:
" - If folding doesn't work, run :TSInstall markdown (or relevant language)
" - Check parser health with :checkhealth nvim-treesitter
" - Update parsers with :TSUpdate
lua << EOF
-- nvim-treesitter `main` branch: no more configs.setup/ensure_installed;
-- parsers are installed explicitly and highlighting is started per-filetype.
-- On /tmp-data-dir machines (see top of file), install parsers to
-- ~/.local/share/nvim/site so they aren't wiped along with /tmp.
if vim.g.pinned_site_dir then
  require('nvim-treesitter').setup { install_dir = vim.g.pinned_site_dir }
end
require('nvim-treesitter').install { 'markdown', 'markdown_inline', 'vim', 'lua' }
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'markdown', 'vim', 'lua' },
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- Indent guides via virtual text (no conceal, so quotes stay visible).
pcall(function()
  require('ibl').setup { scope = { enabled = false } }
end)
EOF

" Enable treesitter-based folding
set foldmethod=expr
set foldexpr=v:lua.vim.treesitter.foldexpr()
set foldlevel=99  " Start with all folds open

" =============================================================================
" # snacks.nvim (fuzzy finder) + LSP
" =============================================================================
" snacks is NOT an LSP client -- it only provides pickers over LSP results.
" The client is Neovim's built-in vim.lsp; nvim-lspconfig ships the per-server
" definitions (cmd, filetypes, root markers) that vim.lsp.enable picks up.
"
" PICKER KEYS:
" - <Space>f  find files          - <Space>/  live grep (ripgrep)
" - <Space>b  buffers             - <Space>w  grep word under cursor
" - <Space>:  command history     - <Space>r  recent files
" LSP KEYS (only active in a buffer with a server attached):
" - gd definition   gr references   gI implementation   gy type definition
" - <Space>s document symbols      <Space>S workspace symbols
" - K hover   <Space>ca code action   <Space>rn rename
" - [d / ]d prev/next diagnostic   <Space>d diagnostics picker
lua << EOF
require('snacks').setup {
  picker = { enabled = true },
  -- Route vim.ui.select through the picker (code actions, etc.)
  input = { enabled = true },
  bigfile = { enabled = true },
}

local Snacks = require('snacks')
local map = vim.keymap.set

map('n', '<leader>f', function() Snacks.picker.files() end, { desc = 'Find files' })
map('n', '<leader>/', function() Snacks.picker.grep() end, { desc = 'Live grep' })
map('n', '<leader>w', function() Snacks.picker.grep_word() end, { desc = 'Grep word' })
map('n', '<leader>b', function() Snacks.picker.buffers() end, { desc = 'Buffers' })
map('n', '<leader>r', function() Snacks.picker.recent() end, { desc = 'Recent files' })
map('n', '<leader>:', function() Snacks.picker.command_history() end, { desc = 'Command history' })
map('n', '<leader>d', function() Snacks.picker.diagnostics() end, { desc = 'Diagnostics' })

-- LSP keymaps, attached per-buffer so they only exist where a server is running.
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local opts = function(desc) return { buffer = ev.buf, desc = desc } end
    map('n', 'gd', function() Snacks.picker.lsp_definitions() end, opts('Goto definition'))
    map('n', 'gD', function() Snacks.picker.lsp_declarations() end, opts('Goto declaration'))
    map('n', 'gr', function() Snacks.picker.lsp_references() end, opts('References'))
    map('n', 'gI', function() Snacks.picker.lsp_implementations() end, opts('Goto implementation'))
    map('n', 'gy', function() Snacks.picker.lsp_type_definitions() end, opts('Goto type definition'))
    map('n', '<leader>s', function() Snacks.picker.lsp_symbols() end, opts('Document symbols'))
    map('n', '<leader>S', function() Snacks.picker.lsp_workspace_symbols() end, opts('Workspace symbols'))
    map('n', 'K', vim.lsp.buf.hover, opts('Hover'))
    map({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts('Code action'))
    map('n', '<leader>rn', vim.lsp.buf.rename, opts('Rename'))
  end,
})

vim.diagnostic.config {
  virtual_text = { prefix = '●' },
  severity_sort = true,
  float = { border = 'rounded', source = true },
}

-- <leader>e: full diagnostic in a float (virtual text truncates at the window
-- edge; this wraps). Press twice to jump inside the float, then q to close.
map('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic' })

-- <leader>E: toggle virtual_lines, which renders the complete message on lines
-- below the code instead of truncated at the end of it.
map('n', '<leader>E', function()
  local shown = vim.diagnostic.config().virtual_lines
  vim.diagnostic.config {
    virtual_lines = not shown and { current_line = true } or false,
    virtual_text = shown and { prefix = '●' } or false,
  }
end, { desc = 'Toggle inline diagnostic detail' })

-- Enable servers. Each name resolves to a config from nvim-lspconfig; the
-- server binary must be on $PATH or nothing starts. Comment out what you
-- don't have installed.
vim.lsp.enable {
  'lua_ls',   -- brew install lua-language-server
  'ts_ls',    -- npm i -g typescript typescript-language-server
  'pyright',  -- npm i -g pyright
}
EOF
