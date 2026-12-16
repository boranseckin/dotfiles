" Plugin-free editor config for servers, shared by vim and nvim.

" A ~/.vimrc stops vim from loading defaults.vim (syntax, filetype, sane backspace, ...), so load
" it explicitly. nvim has these defaults built in.
if !has('nvim')
  unlet! skip_defaults_vim
  source $VIMRUNTIME/defaults.vim
  " nvim is always UTF-8; vim needs it before the '·' in listchars below.
  set encoding=utf-8
endif

set number

set noswapfile
set nobackup

" vim and nvim write incompatible undo files, so they must not share a directory.
set undofile
if !has('nvim')
  set undodir=~/.vim/undo//
  if !isdirectory(expand('~/.vim/undo'))
    call mkdir(expand('~/.vim/undo'), 'p', 0700)
  endif
endif

set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab
set smartindent

set textwidth=100
set colorcolumn=100
set nowrap

set nohlsearch
set incsearch
set ignorecase
set smartcase

set scrolloff=8
set signcolumn=yes

set list
set listchars=trail:·,tab:\ \

" Switch to the alternate buffer (<leader><space>) without saving first. Default in nvim.
set hidden

let g:netrw_keepdir = 0
let g:netrw_banner = 0
let g:netrw_winsize = 30

let mapleader = ' '

nnoremap <leader>ee :Explore<CR>
nnoremap <leader>w :write<CR>
nnoremap <leader><space> <C-^>

" Move the selected lines up and down, re-indenting them.
vnoremap <S-Up> :m '<-2<CR>gv=gv
vnoremap <S-Down> :m '>+1<CR>gv=gv

" System clipboard. Over SSH this only works where the editor can reach a clipboard: nvim 0.10+
" falls back to OSC 52 (the terminal's clipboard), vim needs a +clipboard build and X forwarding.
nnoremap <leader>y "+y
vnoremap <leader>y "+y
nnoremap <leader>p "+p
vnoremap <leader>p "+p

if exists('##ModeChanged')
  augroup line_numbers
    autocmd!
    autocmd ModeChanged *:n* set number norelativenumber
    autocmd ModeChanged n*:* set nonumber relativenumber
  augroup END
endif
