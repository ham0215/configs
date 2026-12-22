" vi互換モードを廃止
set nocompatible

" ステータスバーを常に表示
set laststatus=2

set ambiwidth=double

" インデント: 2スペース
set expandtab
set tabstop=2
set shiftwidth=2
set softtabstop=2
set autoindent
set smartindent

set encoding=UTF-8
set showcmd
set wildmenu

" 行番号・相対行番号
set number
set relativenumber

syntax on
filetype plugin indent on

" 検索
set incsearch
set ignorecase
set smartcase
set hlsearch

" backspace
set backspace=indent,eol,start

" クリップボード連携
set clipboard=unnamed

" insertモードから抜ける
inoremap <silent> jj <ESC>

" <Leader>を,に変更
let mapleader = ","

" dein
set runtimepath+=~/.cache/dein/repos/github.com/Shougo/dein.vim

if dein#load_state('~/.cache/dein')
 call dein#begin('~/.cache/dein')

 call dein#add('~/.cache/dein')

 " unite
 call dein#add('Shougo/unite.vim')
 call dein#add('Shougo/neomru.vim')

 " color
 call dein#add('tomasr/molokai')

 call dein#end()
 call dein#save_state()
endif
if has('vim_starting') && dein#check_install()
  call dein#install()
endif

syntax enable

autocmd ColorScheme * highlight Comment ctermfg=50 guifg=#008800
autocmd ColorScheme * highlight Delimiter ctermfg=144 guifg=#008800
colorscheme molokai

"""""""" unite
" 入力モードで開始する
let g:unite_enable_start_insert=1
" history/yank有効化
let g:unite_source_history_yank_enable = 1

" バッファ一覧
noremap <C-P> :Unite buffer<CR>
" ファイル一覧
noremap <C-N> :UniteWithBufferDir -buffer-name=files file<CR>
" 最近使ったファイルの一覧
noremap <C-Z> :Unite file_mru<CR>
" sourcesを「今開いているファイルのディレクトリ」とする
noremap :uff :<C-u>UniteWithBufferDir file -buffer-name=file<CR>
" history/yank
nnoremap <silent> <C-y> :Unite history/yank<CR>
" ESCキーを2回押すと終了する
au FileType unite nnoremap <silent> <buffer> <ESC><ESC> :q<CR>
au FileType unite inoremap <silent> <buffer> <ESC><ESC> <ESC>:q<CR>

" 背景透過
highlight Normal ctermbg=none
highlight NonText ctermbg=none
highlight LineNr ctermbg=none
highlight Folded ctermbg=none
highlight EndOfBuffer ctermbg=none
