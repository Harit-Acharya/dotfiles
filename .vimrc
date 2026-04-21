" Configuration file for vim
" ------------------------------------------------------------

" --- General Settings ---
set nocompatible            " Use Vim defaults
set modelines=0             " Security fix
set encoding=utf-8

" --- Filetype & Syntax ---
filetype on
filetype plugin on
filetype indent on
syntax on

" --- UI & Visuals ---
set number                  " Show line numbers
set cursorline              " Highlight horizontal line
set cursorcolumn            " Highlight vertical line
set showcmd                 " Show command in bottom bar
set showmode                " Show current mode
set wildmenu                " Enable auto completion
set wildmode=list:longest
set wildignore=*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx

" --- Search ---
set hlsearch
set incsearch
set ignorecase
set smartcase

" --- Formatting ---
set backspace=2
set scrolloff=10
set nowrap

" --- System ---
set history=1000
set nobackup
set nowritebackup

" --- Colors ---
set background=dark

" Use the theme you downloaded in Step 1
try
    colorscheme onehalfdark
catch
    colorscheme onedark      " Fallback if file is missing
endtry

" IMPORTANT: Fixes colors looking 'washed out' in Mac Terminal
if (has("termguicolors"))
 set termguicolors
endif

" --- Status Line ---
set statusline=
set statusline+=\ %F\ %M\ %Y\ %R
set statusline+=%=
set statusline+=\ row:\ %l\ col:\ %c\ percent:\ %p%%
set laststatus=2

" ------------------------------------------------------------
" --- Plugins (C++ Autocomplete with clangd) ---
" ------------------------------------------------------------

call plug#begin('~/.vim/plugged')

Plug 'neoclide/coc.nvim', {'branch': 'release'}

call plug#end()
" Make Enter confirm selection
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

" Required for coc.nvim
set hidden
set updatetime=300
set signcolumn=yes

" Use Tab for completion
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()

inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1] =~# '\s'
endfunction

" LSP key mappings
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gr <Plug>(coc-references)
nmap <silent> K :call CocActionAsync('doHover')<CR>

