if vim.env.TERM == 'xterm-kitty' then
    vim.cmd([[autocmd UIEnter * if v:event.chan ==# 0 | call chansend(v:stderr, "\x1b[>1u") | endif]])
    vim.cmd([[autocmd UILeave * if v:event.chan ==# 0 | call chansend(v:stderr, "\x1b[<1u") | endif]])
end

vim.cmd [[
    if exists('+termguicolors')
        let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
        let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
        set termguicolors
    endif

    set title
    set splitbelow splitright
    set tabstop=8 softtabstop=0 expandtab shiftwidth=4 smarttab
    set number wrap list relativenumber
    set cursorline
    set bg=dark
    set updatetime=300
    set shortmess+=c
    set signcolumn=yes
    set mouse=
    set cino=l1,g0,t0

]]

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- >s,e0,n0,f0,{0,}0,^0,L-1,:s,=s,l0,b0,gs,hs,N0,E0,ps,
-- ts,is,+s,c3,C0,/0,(2s,us,U0,w0,W0,k0,m0,j0,J0,)20,*70,#0,P0

local Plug = vim.fn['plug#']

vim.call('plug#begin')

Plug 'HerringtonDarkholme/yats.vim'
Plug 'jsutlovic/vim-csharp'
Plug 'MaxMEllon/vim-jsx-pretty'
Plug 'othree/yajs.vim'
Plug 'stephpy/vim-yaml'
Plug 'tikhomirov/vim-glsl'
Plug 'aklt/plantuml-syntax'
Plug 'bfrg/vim-c-cpp-modern'
Plug 'd2lang/d2-vim'

Plug 'kylechui/nvim-surround'

Plug 'jiangmiao/auto-pairs'
Plug 'sgur/vim-editorconfig'

--Plug 'rakr/vim-one'
--Plug 'navarasu/onedark.nvim'
Plug 'olimorris/onedarkpro.nvim'
Plug('sonph/onehalf', { ["rtp"] = 'vim' })

--Plug 'nvim-lualine/lualine.nvim'
Plug 'itchyny/lightline.vim'
Plug 'lukas-reineke/indent-blankline.nvim'
Plug 'lewis6991/gitsigns.nvim'

Plug('lervag/vimtex', { ['tag'] = 'v2.15' })
--Plug('xuhdev/vim-latex-live-preview', { ["for"] = 'tex' })

Plug 'neovim/nvim-lspconfig'
--Plug('nvim-treesitter/nvim-treesitter', { ["do"] = ':TSUpdate' })

Plug('ms-jpq/coq_nvim', {["branch"] = 'coq'})
Plug('ms-jpq/coq.thirdparty', {["branch"] = '3p'})
Plug('ms-jpq/coq.artifacts', {["branch"] = 'artifacts'})

vim.call('plug#end')

vim.g["netrw_banner"] = 0
vim.g["netrw_liststyle"] = 3

vim.g["one_allow_italics"] = 1

vim.g["lightline"] = { colorscheme = 'one' }

vim.g["vimtex_view_method"] = 'skim'

vim.keymap.set('n', '<M-h>', '<C-w>h')
vim.keymap.set('n', '<M-j>', '<C-w>j')
vim.keymap.set('n', '<M-k>', '<C-w>k')
vim.keymap.set('n', '<M-l>', '<C-w>l')

vim.keymap.set('n', '<Tab>', '<C-w><C-w>')

vim.keymap.set('t', '<A-Esc>', '<C-\\><C-n>')

--[[
require('onedark').setup {
    transparent = true
}
--]]

require('onedarkpro').setup {
    plugins = {
        treesitter = false,
    },
    options = {
        cursorline = true,
        transparency = true,
        lualine_transparency = true,
        indentline = true,
    }
}

vim.diagnostic.enable = true
vim.diagnostic.config({
    virtual_lines = false,
    virtual_text = true,
})

vim.cmd [[
    colorscheme onehalfdark
    "colorscheme one
    ""colorscheme onedark
    filetype plugin indent on
    syntax enable
]]

vim.api.nvim_create_autocmd('BufReadPost', {
    pattern = '*',
    command = [[
        if line("'\"") >= 1 && line("'\"") <= line("$") && &ft !~# 'commit'
            exe "normal! g`\""
        endif
    ]]
})

--[[
require('lualine').setup {
    options = {
        icons_enabled = false,
        theme = 'auto',
    }
}
--]]

--require('nvim-treesitter').install { 'cpp', 'c', 'rust' }

--[[
require('nvim-treesitter.configs').setup {
    ensure_installed = { "cpp", "c", "rust" },
    sync_install = false,
    auto_install = false,
    highlight = {
        enable = true,
        disable = function(lang, buf)
            local max_filesize = 100 * 1024 -- 100KB
            local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
            if ok and stats and stats.size > max_filesize then
                return true
            end
        end,
    },
    additional_vim_regex_highlighting = false,
}
--]]

require("nvim-surround").setup {}

vim.lsp.enable('rust_analyzer')
vim.lsp.enable('clangd')
vim.lsp.enable('pyright')

vim.lsp.config['vhdl_ls'] = {
    cmd = { '/Users/na2/.cargo/bin/vhdl_ls' },
}
vim.lsp.enable('vhdl_ls')

vim.g.coq_v1 = true
vim.g.coq_settings = {
    auto_start = 'shut-up',
    display = {
        preview = {
            enabled = true,
        },
    },
    keymap = {
        recommended = true,
        jump_to_mark = "<S-CR>",
    },
    clients = {
        buffers = {
            enabled = false,
        },
        tree_sitter = {
            enabled = false,
        },
    },
    completion = {
        skip_after = {
            "{", "}",
            "[", "]",
            "(", ")",
            "*", "=", "+", "^", "-", "/",
            ";",
            " ", "\n", "\r",
        },
    },
}

vim.keymap.set({'i','s'}, '<c-h>', function() vim.snippet.jump(1) end)
vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename)
vim.keymap.set("n", "<leader>e", function() vim.diagnostic.open_float({focus=false}) end)
vim.keymap.set("n", "<leader>f", vim.lsp.buf.code_action);

vim.api.nvim_set_keymap('i', '<Esc>', [[pumvisible() ? "\<C-e><Esc>" : "\<Esc>"]], { expr = true, silent = true })
vim.api.nvim_set_keymap('i', '<C-c>', [[pumvisible() ? "\<C-e><C-c>" : "\<C-c>"]], { expr = true, silent = true })
vim.api.nvim_set_keymap('i', '<BS>', [[pumvisible() ? "\<C-e><BS>" : "\<BS>"]], { expr = true, silent = true })
vim.api.nvim_set_keymap(
  "i",
  "<CR>",
  [[pumvisible() ? (complete_info().selected == -1 ? "\<C-e><CR>" : "\<C-y>") : "\<CR>"]],
  { expr = true, silent = true }
)
vim.api.nvim_set_keymap('i', '<Tab>', [[pumvisible() ? "\<C-n>" : "\<Tab>"]], { expr = true, silent = true })
vim.api.nvim_set_keymap('i', '<S-Tab>', [[pumvisible() ? "\<C-p>" : "\<BS>"]], { expr = true, silent = true })

function SelectSnippetParameterFromInsert()
     vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<CR><Esc><C-m>', true, false, true), 'i', true)
end

vim.api.nvim_set_keymap('i', '<S-CR>', '<cmd>lua SelectSnippetParameterFromInsert()<CR>', { noremap = true })

local coq = require "coq"

--vim.diagnostic.config({
--     virtual_text = false
--})

-- Show line diagnostics automatically in hover window
--vim.o.updatetime = 250
--vim.cmd [[autocmd CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, {focus=false})]]
