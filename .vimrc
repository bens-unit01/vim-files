
set nocompatible              " be iMproved, required
filetype off                  " required
filetype plugin indent on    " required
set foldmethod=marker
set backspace=2
execute pathogen#infect()

"set t_Co=256
"let &t_AB="\e[48;5;%dm"
"let &t_AF="\e[38;5;%dm"

syntax on
set ignorecase
let g:solarized_termcolors=256
"set background=dark
"set background=light
"colorscheme solarized
"colorscheme desert
"colorscheme  DevC++ 


if has('gui_running')
	set guifont=Consolas:h10:cANSI
"       set background=dark
        set background=light
"	set guifont=Courier_New:h10:cANSI
"       colorscheme desert
"       colorscheme warm_grey 
        colorscheme solarized 
"        colorscheme  darkZ 
	set guioptions-=m  "remove menu bar
	set guioptions-=T  "remove toolbar
	set noerrorbells
	set vb t_vb=
" set guifont=Liberation_Mono_for_Powerline:h10 
endif

let mapleader = ","
" buffer explosre
" nnoremap <silent> <F12> :bn<CR>
nnoremap <silent> gt :tabn<CR>
nnoremap <silent> gT :tabp<CR>
nnoremap <silent> gb :bn<CR>
nnoremap <silent> gB :bp<CR>
nnoremap <silent> tt :NERDTreeToggle<CR>
nnoremap <silent> tb :TagbarToggle<CR>
"mapping for CtrlP
let g:ctrlp_working_path_mode = 0
"nnoremap <leader>p :CtrlP C:\Users\user\Documents\Raouf\REPO\switchbot\microcontrollers<CR>
"nnoremap <leader>p :CtrlP C:\Users\user\Documents\Raouf\REPO\tests\ADC-Nordic-test<CR>

"nnoremap <leader>p :CtrlP<CR> 
nnoremap <leader>m :CtrlPMRUFiles<CR> 
"nnoremap <leader>s :CtrlP C:\Users\user\Documents\Raouf\REPO\switchbot\microcontrollers\stm32f4<CR>
"nnoremap <leader>a :CtrlP C:\Users\user\Documents\Raouf\REPO\switchbot\microcontrollers\nordic<CR>

nnoremap <leader>p :CtrlP ~/Documents/Raouf/REPO/drive-path/new-beacon-design-02/<CR>
nnoremap <leader>b :CtrlPBuffer<CR>  
"nnoremap <leader>b :bd<CR>  
"nnoremap <leader>d :CtrlPBookmarkDir<CR>  
nnoremap <leader>d :bd<CR>  
nnoremap <leader>pw :pwd<CR>  
nnoremap <leader>fn :file<CR>  
nnoremap <leader>q :qa<CR>  
nnoremap <leader>w :w<CR>  
"fold, unfold 
nnoremap <leader>, za  
let g:ctrlp_working_path_mode = 'a'

let g:session_autosave='no' 
nnoremap <S-b> :buffers<CR>:bd<Space>
"nnoremap <F5> :buffers<CR>:buffer<Space>
"voir --> https://github.com/jacquesbh/vim-showmarks 
nnoremap <F5> :DoShowMarks<CR>
nnoremap <F6> :NoShowMarks<CR>
"nnoremap <leader>b :buffers<CR>:buffer<Space>
"shorcuts for ctags 
noremap <leader>r <Esc><C-t>
nnoremap <F3>  <C-]>  

nnoremap <leader>a za 

"windows navigation 
nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l
nnoremap <C-c> <C-w>c
noremap <leader>t :tabnew<CR>  
"remove search highlight 
noremap <leader>e :nohlsearch<CR>  
noremap <leader>n :set nu!<CR>  
noremap <leader>r :set rnu!<CR>  
"noremap <leader>t <Esc>:CommandT<CR>
"noremap <leader>c <Esc>:CommandT<CR>

"copy to regs 
noremap <Leader>y "*y
"noremap <Leader>p "*p
noremap <Leader>Y "+y
noremap <Leader>P "+p

" ctags navigation 
noremap <M-h> <C-t> 

imap ;; <Esc> " mapping pour le bouton escape  
imap ii <Esc> " mapping pour le bouton escape  
"map <C-w> <space>

cd ~/notes
set nu
set nobackup
set noswapfile
set hlsearch
set wildmenu                     "auto complete bar horizontale
set wildmode=list:longest,full   "auto complete en +ieurs colonnes 
set tw=400
set formatoptions+=t

"code completion 
filetype plugin on
set omnifunc=syntaxcomplete#Complete


set laststatus=2

let g:airline_powerline_fonts = 1
"fix for vim-airline pluggin
if !exists('g:airline_symbols')
  let g:airline_symbols = {}
endif
" unicode symbols for vim-airline
" unicode symbols
let g:airline_left_sep = '»'
let g:airline_left_sep = ''
let g:airline_right_sep = '«'
let g:airline_symbols.linenr = '¶'
let g:airline_symbols.paste = 'Þ'
let g:airline_section_b = '%{strftime("%c")}'





function! MakeSession()
	let b:sessiondir = $HOME . "/.vim/sessions"  
if (filewritable(b:sessiondir) != 2)
	exe 'silent !mkdir -p ' b:sessiondir
	redraw!
	endif
	let b:filename = b:sessiondir . '/session.vim'
	exe "mksession! " . b:filename
	echo "session saved !" 
	endfunction

function! LoadSession()
	let b:sessiondir = $HOME . "/.vim/sessions"  
	let b:sessionfile = b:sessiondir . "/session.vim"
if (filereadable(b:sessionfile))
	exe 'source ' b:sessionfile
	else
	echo "No session loaded."
	endif
	endfunction

function! DispStatus()
	echo 'Stored paths : '
	echo '-----  ' 
        echo "~/Documents/Raouf/REPO/drive-path/new-beacon-design-02" 
        echo "-----" 
endfunction 


function! ShowColourSchemeName()
    try
        echo g:colors_name
    catch /^Vim:E121/
        echo "default
    endtry
endfunction


"-- pomodoro functions ------ 
function! PomodoroStart()
  let g:timer = timer_start(30000, 'Pomodoro', {'repeat':-1})
  let g:value = 0
endfunction

function! Pomodoro(timer)
  let g:value += 1
  if g:value == 5
    call NewBeep()
  endif
  if g:value == 6
    let g:value = 0
    call EndBreak()
  endif
endfunction

function! EndBreak()
  !echo ^G 'break is over!'
  !task
endfunction

function! NewBeep()
  !echo ^G 'take a break'
  !task
endfunction
 
