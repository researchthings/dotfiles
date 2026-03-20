" https://raw.githubusercontent.com/skwp/dotfiles/master/vimrc
" Adjusted by Randy. Read line 49 (it's the 'vnoremap <Leader>qq...' line below).

"------------------------------------------------------------------------------
" Because `compatible` mode leads to old-vi behavior, we turn it off to enable
" more modern Vim features. This line should always appear before most other
" settings.
"------------------------------------------------------------------------------
set nocompatible

"------------------------------------------------------------------------------
" Potentially source an external file (~/.vimrc.before) if you want to override
" variables (e.g. <Leader>) before loading anything else. Currently commented out.
" Uncomment and place it here if needed.
"------------------------------------------------------------------------------
"if filereadable(expand("~/.vimrc.before"))
"  source ~/.vimrc.before
"endif

"==============================================================================
"                              General Config
"==============================================================================
" set number                 " Show line numbers (commented out here)
set backspace=indent,eol,start  " Allow backspace in insert mode even over indent/eol
set history=1000                " Keep a large command-line history
set showcmd                     " Display incomplete commands in the bottom right
set showmode                    " Display the current mode (e.g. -- INSERT --)
set gcr=a:blinkon0              " Disable cursor blink
set novisualbell                " Disable visual bell
set autoread                    " Automatically reload a file changed outside Vim
set lazyredraw                  " Don't redraw while executing macros (improves speed)
set ttyfast                     " Assume fast terminal connection (historical, harmless)
set nostartofline               " Keep cursor in same column when switching buffers
set title                       " Let Vim set the terminal title (if terminal supports it)

" Allow buffers to exist in the background without being in a window.
" This is typical for modern Vim usage.
set hidden

" Enable syntax highlighting.
syntax on

"------------------------------------------------------------------------------
" Leader key. By default, Vim uses `\`. Here we set it to comma.
"------------------------------------------------------------------------------
let mapleader=","

"==============================================================================
"                            Mapped Hotkeys
"==============================================================================
" ,w to save the current buffer (in normal/insert/visual/command modes)
nnoremap <Leader>w :w<CR>
inoremap <Leader>w <ESC>:w<CR>
vnoremap <Leader>w <ESC><ESC>:w<CR>
cnoremap <Leader>w <ESC><ESC>:w<CR>

" Ctrl-s to save, but requires these in your shell config:
"     stty -ixon
"     bind -r '\C-s'
" (Those disable the terminal flow control so Ctrl-s can be used by Vim.)
nnoremap <C-s> :w<CR>
inoremap <C-s> <ESC>:w<CR>
vnoremap <C-s> <ESC><ESC>:w<CR>
cnoremap <C-s> <ESC><ESC>:w<CR>

" ,qq to save and quit (i.e. :wq). This is line 49 in your snippet (the visual mapping).
nnoremap <Leader>qq :wq<CR>
inoremap <Leader>qq <ESC>:wq<CR>
vnoremap <Leader>qq <ESC><ESC>:wq<CR>  " <- line 49
cnoremap <Leader>qq <ESC><ESC>:wq<CR>

" Clean trailing whitespace quickly with `,tw`.
" `mz` saves current position, then we do the substitution, then clear search highlight, then jump back.
nnoremap <leader>tw mz:%s/\s\+$//<CR>:let @/=''<CR>`z

"------------------------------------------------------------------------------
" Make tabs & trailing spaces visible via <leader>s toggling
"------------------------------------------------------------------------------
set listchars=tab:>-,trail:·,eol:¬
nmap <silent> <leader>s :set nolist!<CR>

" Make the interactive prompts (hit-enter prompts, etc.) shorter
set shortmess=atI
" NOTE: Often you'll see 'set shortmess+=c' or other flags. Adjust as you prefer.

"==============================================================================
"                       Vundle (Plugin Manager) Initialization
"==============================================================================
" Source a file that loads your plugin list if you are using Vundle.
if filereadable(expand("~/.vim/vundles.vim"))
  source ~/.vim/vundles.vim
endif

"==============================================================================
"                  Turn Off Swap Files and Other Backups
"==============================================================================
set noswapfile
set nobackup
set nowb

"==============================================================================
"               Confirm Dialog on Unsaved Changes & Mouse Support
"==============================================================================
set confirm        " Prompt instead of failing a command when there are unsaved changes
set mouse=a        " Enable mouse support in all modes (depends on your terminal)

"==============================================================================
"                         Persistent Undo
"==============================================================================
" Keep undo history across sessions by storing it in a file.
if has('persistent_undo') && !isdirectory(expand('~').'/.vim/backups')
  silent !mkdir ~/.vim/backups > /dev/null 2>&1
  set undodir=~/.vim/backups
  set undofile
endif

"==============================================================================
"                         Indentation
"==============================================================================
set autoindent
"set smartindent
set smarttab
set shiftwidth=4
set softtabstop=4
set tabstop=4
"set textwidth=79
set expandtab
set fileformat=unix
set pastetoggle=<F10>  " Press <F10> to toggle paste mode (useful for clean pasting)

filetype plugin on
filetype indent on

" Typically you might see `set nowrap` if you don't want line wrapping,
" but you have linebreak on, which wraps long lines at "word boundaries."
"set nowrap
set linebreak

"==============================================================================
"                                Folding
"==============================================================================
set foldlevelstart=0
set foldmethod=indent   " Fold based on indentation
set foldnestmax=1000
set nofoldenable        " Don't fold by default (manual folding with za, zc, etc.)

"==============================================================================
"                             Completion
"==============================================================================
set wildmode=list:longest
set wildmenu
set wildignore=*.o,*.obj,*~
set wildignore+=*vim/backups*
set wildignore+=*sass-cache*
set wildignore+=*DS_Store*
set wildignore+=vendor/rails/**
set wildignore+=vendor/cache/**
set wildignore+=*.gem
set wildignore+=log/**
set wildignore+=tmp/**
set wildignore+=*.png,*.jpg,*.gif

"==============================================================================
"                               Scrolling
"==============================================================================
set scrolloff=3         " Begin vertical scrolling 3 lines from the screen edge
set sidescrolloff=3
set sidescroll=1

"==============================================================================
"                                Search
"==============================================================================
set incsearch           " Show match as you type
set hlsearch            " Highlight search matches
set ignorecase          " Case-insensitive search...
set smartcase           " ...but use case-sensitive if uppercase is used

"==============================================================================
"                             Color & Theme
"==============================================================================
color ron               " Use the 'ron' color scheme (built-in). Change as desired.

"==============================================================================
"                       Line Number Toggle Function
"==============================================================================
" This function cycles through three states:
"   - no numbers
"   - absolute numbers
"   - relative numbers
function! NumberToggle()
  if(&rnu == 0 && &nu == 0)
    set nu
  elseif(&nu == 1)
    set nonu
    set rnu
  else
    set nornu
  endif
endfunction
nnoremap <C-n> :call NumberToggle()<CR>

"==============================================================================
"                          WhichColor Function
"==============================================================================
function! WhichColor()
  try
    echo g:colors_name
  catch /^Vim:E121/
    " FIXED: Added missing closing quote
    echo "default"
  endtry
endfunction

"==============================================================================
"                            GCC Compiler Shortcut
"==============================================================================
" This sets the :make command to gcc -o <filename-without-ext> <filename>
set makeprg=gcc\ -o\ %<\ %
