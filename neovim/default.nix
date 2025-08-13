{
  config,
  pkgs,
  lib,
  ...
}:
let
in
{
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    extraConfig = ''
      " The Foundation - Core Settings
      set nocompatible
      set hidden
      set nobackup
      set nowritebackup
      set cmdheight=1
      set updatetime=300
      set shortmess+=c
      set signcolumn=yes

      " The Sacred Space - Leader Key
      let mapleader = " "

      " Swift Navigation - The Art of Movement
      " Universal window navigation (matches tmux)
      nnoremap <M-h> <C-w>h
      nnoremap <M-j> <C-w>j
      nnoremap <M-k> <C-w>k
      nnoremap <M-l> <C-w>l

      " Alternate window navigation for times when Meta is inconvenient
      nnoremap <leader>h <C-w>h
      nnoremap <leader>j <C-w>j
      nnoremap <leader>k <C-w>k
      nnoremap <leader>l <C-w>l

      " The Inner Ring - Most Common Actions
      nnoremap <leader>w :w<CR>                " Swift save
      nnoremap <leader>q :q<CR>                " Swift quit
      nnoremap <leader>e :Ex<CR>               " Swift explore
      nnoremap <leader>f :Files<CR>            " Swift file find
      nnoremap <leader>b :Buffers<CR>          " Swift buffer switch
      nnoremap <leader>/ :Lines<CR>            " Swift line search

      " The Middle Ring - Window Management
      nnoremap <leader>v :vsplit<CR>           " Swift vertical split
      nnoremap <leader>s :split<CR>            " Swift horizontal split

      " Buffer Navigation - The Art of Context
      nnoremap <leader>n :bnext<CR>            " Next buffer
      nnoremap <leader>p :bprevious<CR>        " Previous buffer
      nnoremap <leader>d :bdelete<CR>          " Delete buffer

      " Terminal Mastery
      " Easy terminal escape
      tnoremap <Esc> <C-\><C-n>
      " Terminal navigation (matches normal mode)
      tnoremap <M-h> <C-\><C-n><C-w>h
      tnoremap <M-j> <C-\><C-n><C-w>j
      tnoremap <M-k> <C-\><C-n><C-w>k
      tnoremap <M-l> <C-\><C-n><C-w>l

      " The Outer Ring - LSP Integration
      nnoremap <leader>gd :lua vim.lsp.buf.definition()<CR>
      nnoremap <leader>gr :lua vim.lsp.buf.references()<CR>
      nnoremap <leader>gi :lua vim.lsp.buf.implementation()<CR>
      nnoremap <leader>rn :lua vim.lsp.buf.rename()<CR>
      nnoremap <leader>ca :lua vim.lsp.buf.code_action()<CR>

      " Quick Fixes - The Art of Repair
      nnoremap <leader>ff :lua vim.lsp.buf.formatting()<CR>
      nnoremap <leader>] :lua vim.diagnostic.goto_next()<CR>
      nnoremap <leader>[ :lua vim.diagnostic.goto_prev()<CR>

      " Search Enlightenment
      nnoremap <leader>ps :lua require('telescope.builtin').grep_string({ search = vim.fn.input("Grep For > ")})<CR>

      " The Sacred Mappings of Insert Mode
      " Quick pairs
      inoremap {<CR> {<CR>}<ESC>O
      inoremap [<CR> [<CR>]<ESC>O
      inoremap (<CR> (<CR>)<ESC>O

      " Terminal Enhancement
      " Open terminal in vertical split
      nnoremap <leader>tv :vsplit term://zsh<CR>
      " Open terminal in horizontal split
      nnoremap <leader>ts :split term://zsh<CR>
    '';
  };
}
