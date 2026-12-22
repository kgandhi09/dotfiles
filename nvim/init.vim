call plug#begin()
    Plug 'michaeldyrynda/carbon'
    Plug 'startup-nvim/startup.nvim'
    Plug 'ttibsi/pre-commit.nvim'
    Plug 'nvim-lua/plenary.nvim'
    Plug 'nvim-lua/popup.nvim'
    Plug 'MattesGroeger/vim-bookmarks'
    Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }
    " Plug 'LinArcX/telescope-ports.nvim'  " repo removed from GitHub, can no longer be installed
    Plug 'tom-anders/telescope-vim-bookmarks.nvim'
    Plug 'nvim-telescope/telescope-file-browser.nvim'
    Plug 'fannheyward/telescope-coc.nvim'
    Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
    Plug 'junegunn/fzf.vim'
    Plug 'neoclide/coc.nvim', {'branch': 'release'}
    Plug 'APZelos/blamer.nvim'
    Plug 'tpope/vim-commentary'
    Plug 'sheerun/vim-polyglot'
    Plug 'preservim/tagbar'
    Plug 'craigemery/vim-autotag'
    Plug 'stevearc/dressing.nvim'
    Plug 'dart-lang/dart-vim-plugin'
    Plug 'mtikekar/vim-bsv'
    Plug 'nyoom-engineering/oxocarbon.nvim'
    Plug 'ibhagwan/fzf-lua'
    Plug 'rcarriga/nvim-notify'
    Plug 'lukas-reineke/indent-blankline.nvim'
    Plug 'MunifTanjim/nui.nvim'
    Plug 'folke/noice.nvim'
    Plug 'uga-rosa/ccc.nvim'
    Plug 'simeji/winresizer'
    Plug 'xiyaowong/transparent.nvim'
    Plug 'AckslD/nvim-neoclip.lua'
    Plug 'VonHeikemen/searchbox.nvim'
    Plug 'nacro90/numb.nvim'
    Plug 'nvim-tree/nvim-web-devicons'
    Plug 'nvim-lualine/lualine.nvim'
    Plug 'folke/snacks.nvim'
    Plug 'lewis6991/gitsigns.nvim'
    Plug 'DaanHessen/nvim-docx'
call plug#end()

" transparent bg
autocmd vimenter * hi Normal guibg=NONE ctermbg=NONE

" ❯
"
" indent settings
set autoindent expandtab tabstop=4 shiftwidth=4
set autoindent

set mouse=a
set clipboard=unnamedplus
set number
set cursorline
highlight CursorLine guibg=#222222

set laststatus=0
" Draw horizontal split borders while keeping the bottom statusline hidden.
set statusline=%=
set fillchars+=stl:─,stlnc:─

inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"
nnoremap <silent> K :call CocActionAsync('doHover')<CR>
nnoremap <silent> <leader>gd :call CocActionAsync('jumpDefinition')<CR>
nnoremap <silent> <leader>gs :call CocActionAsync('jumpDefinition', 'split')<CR>
nnoremap <silent> <leader>gv :call CocActionAsync('jumpDefinition', 'vsplit')<CR>

" lualine settings
lua << EOF
require('lualine').setup {
  options = {
    theme = 'wombat',
    globalstatus = false,
  },

  sections = {},       -- disable bottom statusline
  inactive_sections = {},

  winbar = {
    lualine_a = {'mode'},
    lualine_b = {'branch', 'diff', 'diagnostics'},
    lualine_c = {'filename'},
    lualine_x = {'encoding', 'fileformat', 'filetype'},
    lualine_y = {'progress'},
    lualine_z = {'location'},
  },

  inactive_winbar = {
    lualine_c = {'filename'},
    lualine_x = {'location'},
  },
}
EOF

lua << EOF
require("nvim-docx").setup({
  -- Base directory for per-document workspaces (extracted images)
  temp_dir = vim.fn.stdpath("cache") .. "/nvim-docx",

  -- Markdown dialect ("markdown" or "gfm"; gfm drops image size attributes)
  markdown_format = "markdown",

  -- Delete a document's workspace when its buffer is closed
  auto_cleanup = true,

  -- Keep the original styles, headers, footers, themes and page setup on save
  preserve_styles = true,

  -- Line wrapping of paragraphs in the Markdown view ("none" or "auto")
  wrap = "none",

  -- Tracked changes: "accept" (default), "reject" or "all"
  track_changes = nil,

  -- Show document properties (title, author, ...) as YAML front matter
  frontmatter = false,

  -- Verbose notifications
  debug = false,
})
EOF

syntax on
hi Visual cterm=none ctermbg=darkgrey ctermfg=white

" Floating border highlight settings
autocmd VimEnter * highlight FloatBorder guifg=#25c2a0 guibg=NONE

" Make the inactive window a little dimmer
autocmd WinEnter * setlocal winhighlight=Normal:Normal,NormalNC:NormalDim
autocmd WinLeave * setlocal winhighlight=Normal:NormalDim

highlight NormalDim guibg=#0c0c0c guifg=NONE

" Window seperator border color
highlight WinSeparatorActive guifg=#78a9ff guibg=NONE
highlight ActiveWindow   guifg=#f8f8f2 guibg=#000000
highlight InactiveWindow guifg=#4a4a4a guibg=#222222

highlight ActiveBorder guifg=#555555 guibg=#222222
highlight InactiveBorder guifg=#555555 guibg=#222222

highlight CursorLine guibg=#222222

autocmd WinEnter * setlocal winhighlight=Normal:ActiveWindow,NormalNC:ActiveWindow,WinSeparator:ActiveBorder,StatusLine:ActiveBorder,StatusLineNC:InactiveBorder | setlocal cursorline
autocmd WinLeave * setlocal winhighlight=Normal:InactiveWindow,NormalNC:InactiveWindow,WinSeparator:InactiveBorder,StatusLine:ActiveBorder,StatusLineNC:InactiveBorder | setlocal nocursorline

" Theme
" let g:gruvbox_contrast_dark = 'hard'
" set background=dark
colorscheme oxocarbon

" To expand your window size toward upper using upper arrow (instead of k)
let g:winresizer_keycode_up = "\<UP>"
" To expand your window size toward lower using down arrow (instead of j)
let g:winresizer_keycode_down = "\<DOWN>"
" To expand your window size toward left using left arrow (instead of h)
let g:winresizer_keycode_left = "\<LEFT>"
" To expand your window size toward right using right arrow (instead of l)
let g:winresizer_keycode_right = "\<RIGHT>"

" Greeter
lua << EOF
require("startup").setup({theme = "dashboard"})
EOF

nnoremap <leader>pc :Precommit<CR>

" augroup dynamic_highlight
"     autocmd!
"     autocmd CursorMoved,TextChanged * call clearmatches()
" augroup END

let g:lsc_auto_map = v:true


lua << EOF
require("notify").setup({
    background_colour = "#000000", -- Use the background color of Normal highlight group
})
EOF

" Map for no highlight
nnoremap <leader>nh :nohlsearch<CR>

" numb settings
lua << EOF
require('numb').setup()
EOF

" web devicons settings
lua << EOF
require('nvim-web-devicons').setup()
EOF

" Telescopes settings
autocmd VimEnter * highlight TelescopeBorder guifg=#78a9ff guibg=#000000
autocmd VimEnter * highlight TelescopePromptBorder guifg=#78a9ff guibg=#000000
autocmd VimEnter * highlight TelescopeNormal guibg=#000000
autocmd VimEnter * highlight TelescopePromptNormal guibg=#000000
autocmd VimEnter * highlight TelescopePromptPrefix guifg=#000000 guibg=#000000
lua << EOF

local actions = require("telescope.actions")

require("telescope").setup({

    defaults = {

        border = true,

        winblend = 0,

        borderchars = {
            "─", "│", "─", "│",
            "╭", "╮", "╯", "╰"
        },

        prompt_prefix = " 🔍 ",
        selection_caret = "➜ ",

        results_title = false,
        preview_title = false,
        prompt_title = false,

        layout_config = {
            scroll_speed = 1,
            prompt_position = "bottom",
        },

        mappings = {

            i = {
                ["<C-h>"] = "which_key",
                ["dd"] = actions.delete_buffer,

                ["<ScrollWheelUp>"] =
                    actions.preview_scrolling_up,

                ["<ScrollWheelDown>"] =
                    actions.preview_scrolling_down,
            },

            n = {
                ["<ScrollWheelUp>"] =
                    actions.preview_scrolling_up,

                ["<ScrollWheelDown>"] =
                    actions.preview_scrolling_down,
            },
        },
    },


    extensions = {
        file_browser = {
            theme = "ivy",
            hijack_netrw = true,
            grouped = true,
            display_stat = false,

            border = true,

            borderchars = {
                "─", "│", "─", "│",
                "╭", "╮", "╯", "╰"
            },

            mappings = {},

            layout_strategy = "horizontal",

            layout_config = {
                width = 0.90,
                height = 0.90,
                prompt_position = "top",

                -- Results/file list on left, preview on right
                mirror = false,

                -- Width of preview pane
                preview_width = 0.65,
            },
        },        
        coc = {
            prefer_locations = true,
            push_cursor_on_edit = true,
            timeout = 3000,
        },
    },
})


require("telescope").load_extension("coc")
pcall(require("telescope").load_extension, "ports")
require("telescope").load_extension("vim_bookmarks")
require("telescope").load_extension("file_browser")

EOF
nnoremap <leader>ff :lua require('telescope.builtin').find_files({ border = true })<CR>
nnoremap <leader>fl <cmd>Telescope current_buffer_fuzzy_find<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap <leader>gf <cmd>Telescope git_files<cr>
nnoremap <leader>fb <cmd>Telescope buffers<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>
nnoremap <leader>vo <cmd>Telescope vim_options<cr>
nnoremap <leader>mp <cmd>Telescope man_pages<cr>
nnoremap <leader>fk <cmd>Telescope keymaps<cr>
nnoremap <leader>fd <cmd>Telescope coc diagnostics<cr>
nnoremap <leader>fc <cmd>Telescope neoclip<cr>
nnoremap <leader>pv <cmd>Telescope file_browser path=%:p:h<cr>
nnoremap <silent> <leader>co :call CocAction('showOutgoingCalls')<CR>
nnoremap <C-t>      <cmd>Telescope file_browser path=<root-directly><cr>
nnoremap ma <cmd>Telescope vim_bookmarks current_file<cr>

" Change the background of the scrollbar
autocmd VimEnter * highlight Satellite guifg=NONE guibg=#161616

" searchbox settings
lua << EOF
require('searchbox').setup({
  defaults = {
    reverse = false,
    exact = false,
    prompt = ' ',
    modifier = 'disabled',
    confirm = 'off',
    clear_matches = true,
    show_matches = false,
  },
  popup = {
    relative = 'win',
    position = {
      row = '5%',
      col = '50%',
    },
    size = 40,
    border = {
      style = 'rounded',
      text = {
        top = ' Search ',
        top_align = 'center',
      },
    },
    win_options = {
      winhighlight = 'Normal:Normal,FloatBorder:FloatBorder',
    },
  },
  hooks = {
    before_mount = function(input)
      -- code
    end,
    after_mount = function(input)
      -- code
    end,
    on_done = function(value, search_type)
      -- code
    end
  }
})
EOF
nnoremap <leader>s :SearchBoxReplace<CR>

" Neoclip settings
lua << EOF
require('neoclip').setup({
  history = 1000,
  enable_persistent_history = false,
  length_limit = 1048576,
  continuous_sync = false,
  db_path = vim.fn.stdpath("data") .. "/databases/neoclip.sqlite3",
  filter = nil,
  preview = true,
  prompt = nil,
  default_register = { '"', '+' },
  default_register_macros = 'q',
  enable_macro_history = true,
  content_spec_column = false,
  disable_keycodes_parsing = false,
  dedent_picker_display = false,
  initial_mode = 'insert',
  on_select = {
	move_to_front = false,
	close_telescope = true,
  },
  on_paste = {
	set_reg = false,
	move_to_front = false,
	close_telescope = true,
  },
  on_replay = {
	set_reg = false,
	move_to_front = false,
	close_telescope = true,
  },
  on_custom_action = {
	close_telescope = true,
  },
  keys = {
	telescope = {
	  i = {
		select = '<cr>',
		paste = '<c-p>',
		paste_behind = '<c-k>',
		replay = '<c-q>',  -- replay a macro
		delete = '<c-d>',  -- delete an entry
		edit = '<c-e>',  -- edit an entry
		custom = {},
	  },
	  n = {
		select = '<cr>',
		paste = 'p',
		--- It is possible to map to more than one key.
		-- paste = { 'p', '<c-p>' },
		paste_behind = 'P',
		replay = 'q',
		delete = 'd',
		edit = 'e',
		custom = {},
	  },
	},
	fzf = {
	  select = 'default',
	  paste = 'ctrl-p',
	  paste_behind = 'ctrl-k',
	  custom = {},
	},
  },
})
EOF

" Treesitter configuration
" lua << EOF
" require'nvim-treesitter.configs'.setup {
"   -- A list of parser names, or "all" (the listed parsers MUST always be installed)
"   ensure_installed = { "c", "cpp", "cmake", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline" },

"   -- Install parsers synchronously (only applied to `ensure_installed`)
"   sync_install = false,

"   -- Automatically install missing parsers when entering buffer
"   -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
"   auto_install = true,

"   -- List of parsers to ignore installing (or "all")
"   ignore_install = { "javascript" },

"   ---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
"   -- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!

"   highlight = {
"     enable = true,

"     -- NOTE: these are the names of the parsers and not the filetype. (for example if you want to
"     -- disable highlighting for the `tex` filetype, you need to include `latex` in this list as this is
"     -- the name of the parser)
"     -- list of language that will be disabled
"     -- Or use a function for more flexibility, e.g. to disable slow treesitter highlight for large files
"     disable = function(lang, buf)
"         local max_filesize = 100 * 1024 -- 100 KB
"         local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
"         if ok and stats and stats.size > max_filesize then
"             return true
"         end
"     end,

"     -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
"     -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
"     -- Using this option may slow down your editor, and you may see some duplicate highlights.
"     -- Instead of true it can also be a list of languages
"     additional_vim_regex_highlighting = false,
"   },
" }
" EOF

" Indent Blankline settings
lua << EOF
require("ibl").setup { scope = { enabled = false} }
EOF

" Noice settings
lua << EOF
require("noice").setup({
  lsp = {
    -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
      ["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
    },
  },
  -- you can enable a preset for easier configuration
  presets = {
    bottom_search = true, -- use a classic bottom cmdline for search
    command_palette = true, -- position the cmdline and popupmenu together
    long_message_to_split = true, -- long messages will be sent to a split
    inc_rename = false, -- enables an input dialog for inc-rename.nvim
    lsp_doc_border = false, -- add a border to hover docs and signature help
  },
  routes = {
    {
      filter = { event = "msg_show", kind = "", find = "NERDTree" },
      opts = { skip = true },  -- Prevent Noice from capturing the message
    },
  },
})
EOF

" CCC settings
lua << EOF
require("ccc").setup()
EOF
nnoremap <leader>ccc :CccPick<CR>

" Fuzzy search
nnoremap <C-p> :Files ~/<CR>
let g:fzf_action = {
  \ 'ctrl-t': 'tab split',
  \ 'ctrl-x': 'split',
  \ 'ctrl-v': 'vsplit'
  \}
nmap <Leader>l :BLines<CR>
nmap <Leader>L :Lines<CR>

" vim-indent-guides settings
let g:indent_guides_enable_on_vim_startup = 1

" Git blame toggle
let g:blamer_enabled = 1

nnoremap <leader>sr :SourcetrailRefresh<CR>
nnoremap <leader>sc :SourcetrailActivateToken<CR>

" Vim Navigate splits mapping
" Use ctrl-[hjkl] to select the active split!
nmap <silent> <c-k> :wincmd k<CR>
nmap <silent> <c-j> :wincmd j<CR>
nmap <silent> <c-h> :wincmd h<CR>
nmap <silent> <c-l> :wincmd l<CR>

" Tag file generation
let g:autotagTagsFile="~/.tags"

" Cpp Setup
syntax on
filetype plugin indent on

" Flutter Mapping
" nnoremap <leader>fr <cmd> :CocCommand flutter.run<CR>
" nnoremap <leader>fa <cmd> :CocCommand flutter.attach<CR>
" nnoremap <leader>fd <cmd> :CocCommand flutter.doctor<CR>
" nnoremap <leader>fdr <cmd> :CocCommand flutter.dev.hotReload<CR>
" nnoremap <leader>fdx <cmd> :CocCommand flutter.dev.hotRestart<CR>

" Tagbar toggle
nnoremap <leader>x <cmd> :TagbarToggle<CR>
nnoremap <leader>p  <cmd> :TagbarTogglePause<CR>

" Remap keys to jum to beginning and end of functions
nnoremap ]] ][
nnoremap ][ ]]

" Commentary
nnoremap <leader>gc <cmd> :Commentary <CR>

" snacks 
lua << EOF
require("snacks").setup({
  bigfile = { enabled = true },
  dashboard = { enabled = true },
  explorer = { enabled = true },
  indent = { enabled = true },
  input = { enabled = true },
  notifier = { enabled = true },
  picker = { enabled = true },
  quickfile = { enabled = true },
  scope = { enabled = true },
  scroll = { enabled = true },
  statuscolumn = { enabled = true },
  words = { enabled = true },
})
EOF

" GitSigns - Git changes
lua << EOF

local gitsigns = require("gitsigns")

gitsigns.setup({

    -- ========================================================
    -- Unstaged changes
    -- ========================================================

    signs = {
        add          = { text = "+|" },
        change       = { text = "~|" },
        delete       = { text = "-|" },
        topdelete    = { text = "-|" },
        changedelete = { text = "~|" },
        untracked    = { text = "?|" },
    },


    -- ========================================================
    -- Staged changes
    -- ========================================================

    signs_staged = {
        add          = { text = "⊕" },
        change       = { text = "≋" },
        delete       = { text = "⊖" },
        topdelete    = { text = "⊖" },
        changedelete = { text = "≋" },
        untracked    = { text = "?" },
    },

    signs_staged_enable = true,


    -- ========================================================
    -- Display
    -- ========================================================

    signcolumn = true,

    -- Don't highlight line numbers
    numhl = false,

    -- Don't color complete lines
    linehl = true,

    -- Don't show inline word diff permanently
    word_diff = false,

    attach_to_untracked = true,

    watch_gitdir = {
        follow_files = true,
    },

    auto_attach = true,

    current_line_blame = false,

    sign_priority = 6,
    update_debounce = 100,


    -- ========================================================
    -- Keybindings
    -- ========================================================

    on_attach = function(bufnr)

        local gs = require("gitsigns")

        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(
                mode,
                lhs,
                rhs,
                {
                    buffer = bufnr,
                    silent = true,
                    desc = desc,
                }
            )
        end


        -- ----------------------------------------------------
        -- Navigate Git changes
        -- ----------------------------------------------------

        map("n", "]g", function()
            if vim.wo.diff then
                vim.cmd.normal({
                    "]c",
                    bang = true
                })
            else
                gs.nav_hunk("next")
            end
        end, "Next Git change")


        map("n", "[g", function()
            if vim.wo.diff then
                vim.cmd.normal({
                    "[c",
                    bang = true
                })
            else
                gs.nav_hunk("prev")
            end
        end, "Previous Git change")



    end,
})


-- ============================================================
-- Git gutter colors
-- VS Code-like
-- ============================================================

local function setup_git_colors()

    -- --------------------------------------------------------
    -- Unstaged
    -- --------------------------------------------------------

    -- Added
    vim.api.nvim_set_hl(
        0,
        "GitSignsAdd",
        {
            fg = "#2EA043",
            bg = "NONE",
            bold = true,
        }
    )

    -- Changed
    vim.api.nvim_set_hl(
        0,
        "GitSignsChange",
        {
            fg = "#0078D4",
            bg = "NONE",
            bold = true,
        }
    )

    -- Deleted
    vim.api.nvim_set_hl(
        0,
        "GitSignsDelete",
        {
            fg = "#F85149",
            bg = "NONE",
            bold = true,
        }
    )

    vim.api.nvim_set_hl(
        0,
        "GitSignsTopdelete",
        {
            fg = "#F85149",
            bg = "NONE",
            bold = true,
        }
    )

    vim.api.nvim_set_hl(
        0,
        "GitSignsChangedelete",
        {
            fg = "#0078D4",
            bg = "NONE",
            bold = true,
        }
    )

    vim.api.nvim_set_hl(
        0,
        "GitSignsUntracked",
        {
            fg = "#2EA043",
            bg = "NONE",
            bold = true,
        }
    )


    -- --------------------------------------------------------
    -- Staged
    -- --------------------------------------------------------

    vim.api.nvim_set_hl(
        0,
        "GitSignsStagedAdd",
        {
            fg = "#50FA7B",
            bg = "NONE",
            bold = true,
        }
    )

    vim.api.nvim_set_hl(
        0,
        "GitSignsStagedChange",
        {
            fg = "#8BE9FD",
            bg = "NONE",
            bold = true,
        }
    )

    vim.api.nvim_set_hl(
        0,
        "GitSignsStagedDelete",
        {
            fg = "#FF79C6",
            bg = "NONE",
            bold = true,
        }
    )

    vim.api.nvim_set_hl(
        0,
        "GitSignsStagedTopdelete",
        {
            fg = "#FF79C6",
            bg = "NONE",
            bold = true,
        }
    )

    vim.api.nvim_set_hl(
        0,
        "GitSignsStagedChangedelete",
        {
            fg = "#8BE9FD",
            bg = "NONE",
            bold = true,
        }
    )

end


setup_git_colors()


-- Reapply colors whenever the colorscheme changes
vim.api.nvim_create_autocmd(
    "ColorScheme",
    {
        callback = setup_git_colors,
    }
)


-- Keep sign-column background transparent
vim.api.nvim_set_hl(
    0,
    "SignColumn",
    {
        bg = "NONE",
    }
)

EOF
autocmd VimLeave * silent! call system("printf '\\e[4 q' > /dev/tty")
