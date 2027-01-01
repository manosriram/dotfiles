set nocompatible

" Plugins first, so plugin colorschemes/ftplugins are on runtimepath
" before anything below references them.
let g:user_emmet_leader_key=','
call plug#begin('~/.vim/plugged')
Plug 'scrooloose/nerdtree', { 'on': ['NERDTreeToggle', 'NERDTreeFocus'] }
Plug 'flazz/vim-colorschemes'
Plug 'prettier/vim-prettier', { 'do': 'npm install' }
Plug 'mattn/emmet-vim'
Plug 'Chiel92/vim-autoformat'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'neoclide/coc.nvim', {'branch': 'master' }
Plug 'preservim/nerdcommenter'
Plug 'fatih/vim-go', { 'for': 'go' }
Plug 'davidhalter/jedi-vim', { 'for': 'python' }
Plug 'itchyny/lightline.vim'
call plug#end()   " also runs: filetype plugin indent on, syntax enable

" General
set encoding=UTF-8
set number relativenumber
set laststatus=2
set noshowmode
set noswapfile
set autoread
set nowrap
set splitbelow splitright
set hlsearch incsearch
set backspace=indent,eol,start
set maxmempattern=20000
set ttimeout ttimeoutlen=100 timeoutlen=3000
set belloff=all noerrorbells visualbell t_vb=
set signcolumn=number

" Indentation
set tabstop=4 softtabstop=4 shiftwidth=4 noexpandtab smarttab
au BufNewFile,BufRead *.go setlocal noet ts=4 sw=4 sts=4

" Cursor shape: underline in insert, block in normal
set guicursor=i:hor25-iCursor,n:block-Cursor/lCursor
let &t_SI = "\e[3 q"
let &t_EI = "\e[2 q"

" Colors
set bg=dark
set t_Co=256
let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
set termguicolors
let base16colorspace=256
silent! colorscheme jellybeans
let g:lightline = {'colorscheme': 'simpleblack'}

hi Visual term=reverse cterm=reverse guibg=White
hi Search cterm=NONE ctermbg=0 ctermfg=grey
hi MatchParen cterm=NONE ctermbg=NONE ctermfg=green
hi LineNr guifg=white
hi EndOfBuffer ctermfg=white

" Mappings
let mapleader=" "

map <Enter> o<ESC>
map / /\v
map z dd
map tvv :vert term<CR>
map thh :term<CR>

nnoremap <C-j> <C-w><C-j>
nnoremap <C-k> <C-w><C-k>
nnoremap <C-l> <C-w><C-l>
nnoremap <C-h> <C-w><C-h>
nnoremap ,v <C-w>v
nnoremap ,h <C-w>s
nnoremap <C-e> :set nomore <Bar> :ls <Bar> :set more <CR>:b<Space>

nnoremap <Leader>l :tabnext<CR>
nnoremap <Leader>h :tabprev<CR>
nnoremap <Leader>t :tabnew<CR>
nnoremap <Leader>x :tabclose<CR>

" NERDTree
map <silent> <C-b> :NERDTreeFocus<CR>
map <silent> <C-n> :NERDTreeToggle<CR>
let g:NERDSpaceDelims = 1
let g:NERDTreeDirArrows = 0

" fzf.vim
map ;b :Buffers<CR>
map ;f :Files<CR>
map ;w :Windows<CR>

" coc completion menu
inoremap <expr><C-k> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <expr><C-j> coc#pum#visible() ? coc#pum#next(1) : "\<C-h>"
inoremap <silent><expr> <Tab> coc#pum#visible() ? coc#pum#confirm() : "\<Tab>"
inoremap <silent><expr> <C-x><C-o> coc#refresh()

" vim-go (guru was removed from vim-go; use gopls)
let g:go_gopls_enabled = 1
let g:go_info_mode = 'gopls'
let g:go_auto_type_info = 1
