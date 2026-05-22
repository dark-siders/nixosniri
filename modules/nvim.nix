{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;

    plugins = [
      pkgs.vimPlugins.plenary-nvim
      pkgs.vimPlugins.nvim-lspconfig
      pkgs.vimPlugins.nvim-cmp
      pkgs.vimPlugins.cmp-nvim-lsp
      pkgs.vimPlugins.cmp-buffer
      pkgs.vimPlugins.cmp-path
      pkgs.vimPlugins.cmp-git
      pkgs.vimPlugins.cmp_luasnip
      pkgs.vimPlugins.luasnip
      pkgs.vimPlugins.nvim-treesitter
      pkgs.vimPlugins.gruvbox-nvim
      pkgs.vimPlugins.catppuccin-nvim
      pkgs.vimPlugins.lualine-nvim
      pkgs.vimPlugins.bufferline-nvim
      pkgs.vimPlugins.nvim-web-devicons
      pkgs.vimPlugins.telescope-nvim
      pkgs.vimPlugins.telescope-fzf-native-nvim
      pkgs.vimPlugins.neo-tree-nvim
      pkgs.vimPlugins.nui-nvim
      pkgs.vimPlugins.fzf-lua
      pkgs.vimPlugins.nvim-autopairs
      pkgs.vimPlugins.nvim-comment
      pkgs.vimPlugins.toggleterm-nvim
      pkgs.vimPlugins.auto-save-nvim
      pkgs.vimPlugins.null-ls-nvim
      pkgs.vimPlugins.markdown-preview-nvim
      pkgs.vimPlugins.mason-nvim
      pkgs.vimPlugins.lsp-progress-nvim
    ];

    extraLuaConfig = ''
      -- Basic Options
      vim.opt.mouse = "a"
      vim.opt.encoding = "utf-8"
      vim.opt.fileencoding = "utf-8"
      vim.opt.number = true
      vim.opt.cursorline = false
      vim.opt.swapfile = false
      vim.opt.scrolloff = 7
      vim.opt.tabstop = 4
      vim.opt.softtabstop = 4
      vim.opt.shiftwidth = 4
      vim.opt.expandtab = true
      vim.opt.autoindent = true
      vim.opt.fileformat = "unix"
      vim.opt.smartindent = true
      vim.opt.splitbelow = true
      vim.opt.splitright = true
      vim.opt.termguicolors = true
      vim.opt.clipboard = "unnamedplus"
      
      vim.cmd("colorscheme gruvbox")

      -- Mappings
      vim.g.mapleader = " "
      vim.keymap.set("n", "<leader>n", ":Neotree<CR>", { noremap = true })
      vim.keymap.set("i", "jk", "<Esc>", { noremap = true })
      vim.keymap.set("n", ",<Space>", ":nohlsearch<CR>", { noremap = true })
      vim.keymap.set("n", "<leader>f", ":Telescope find_files<CR>", { noremap = true })
      vim.keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>", { noremap = true })
      vim.keymap.set("n", "<leader>e", ":bn<CR>")
      vim.keymap.set("n", "<leader>w", ":bp<CR>")
      vim.keymap.set("n", "<leader>x", ":bd<CR>")
      vim.keymap.set("n", "<leader>wh", ":wincmd h<CR>")
      vim.keymap.set("n", "<leader>wj", ":wincmd j<CR>")
      vim.keymap.set("n", "<leader>wk", ":wincmd k<CR>")
      vim.keymap.set("n", "<leader>wl", ":wincmd l<CR>")
      vim.keymap.set("n", "<leader>mp", ":MarkdownPreviewToggle<CR>")

      -- Plugin Setups
      require("nvim-autopairs").setup({})
      
      require("bufferline").setup({
        options = {
          buffer_close_icon = "",
          mode = "buffers",
          offsets = {
            { filetype = "neo-tree", text = "File Explorer", separator = true, padding = 1 }
          },
          diagnostics = "nvim_lsp",
          indicator = { icon = "  ", style = "icon" },
        }
      })

      local cmp = require("cmp")
      cmp.setup({
        snippet = { 
          expand = function(args) 
            require("luasnip").lsp_expand(args.body) 
          end 
        },
        window = { completion = cmp.config.window.bordered(), documentation = cmp.config.window.bordered() },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_next_item() else fallback() end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_prev_item() else fallback() end
          end, { "i", "s" })
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" }, { name = "luasnip" }
        }, { { name = "buffer" }, { name = "nvim_lsp_signature_help" } })
      })

      require("nvim_comment").setup({
        line_mapping = "<leader>cl",
        operator_mapping = "<leader>c"
      })

      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      local on_attach = function(client, bufnr)
        local opts = { buffer = bufnr, noremap = true, silent = true }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
        vim.keymap.set("n", "<space>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<space>e", vim.diagnostic.open_float, opts)
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
        vim.keymap.set("n", "<space>q", vim.diagnostic.setloclist, opts)
        vim.keymap.set("n", "<space>f", function() vim.lsp.buf.format({ async = true }) end, opts)
      end

      require("lspconfig").pyright.setup({
        capabilities = capabilities,
        on_attach = on_attach,
         settings = {
           python = {
             analysis = {
               autoSearchPaths = true,
               useLibraryCodeForTypes = true,
               diagnosticMode = "workspace",
             },
           },
         },
       })
       require("lspconfig").ts_ls.setup({ 
         capabilities = capabilities,
         on_attach = on_attach
       })

      local colors = {
        blue = "#80a0ff", cyan = "#79dac8", black = "#080808", white = "#c6c6c6",
        red = "#ff5189", brown = "#282828ff", grey = "#303030"
      }
      local bubbles_theme = {
        normal = { a = { fg = colors.black, bg = colors.brown }, b = { fg = colors.white, bg = colors.grey }, c = { fg = colors.black, bg = colors.black } },
        insert = { a = { fg = colors.black, bg = colors.blue } },
        visual = { a = { fg = colors.black, bg = colors.cyan } },
        replace = { a = { fg = colors.black, bg = colors.red } },
        inactive = { a = { fg = colors.white, bg = colors.black }, b = { fg = colors.white, bg = colors.black }, c = { fg = colors.black, bg = colors.black } }
      }
      require("lualine").setup({
        options = { theme = bubbles_theme, component_separators = "|", section_separators = { left = "", right = "" } },
        sections = {
          lualine_a = { { "mode", separator = { left = "" }, right_padding = 2 } },
          lualine_b = { "filename", "branch" },
          lualine_c = { "fileformat" },
          lualine_x = {},
          lualine_y = { "filetype", "progress" },
          lualine_z = { { "location", separator = { right = "" }, left_padding = 2 } },
        },
        inactive_sections = {
          lualine_a = { "filename" }, lualine_b = {}, lualine_c = {}, lualine_x = {}, lualine_y = {}, lualine_z = { "location" }
        }
      })

      vim.cmd([[
        augroup lualine_augroup
          autocmd!
          autocmd User LspProgressStatusUpdated lua require("lualine").refresh()
        augroup END
      ]])

      vim.fn.sign_define("DiagnosticSignError", { text = " ", texthl = "DiagnosticSignError" })
      vim.fn.sign_define("DiagnosticSignWarn", { text = " ", texthl = "DiagnosticSignWarn" })
      vim.fn.sign_define("DiagnosticSignInfo", { text = " ", texthl = "DiagnosticSignInfo" })
      vim.fn.sign_define("DiagnosticSignHint", { text = "󰌵", texthl = "DiagnosticSignHint" })
      require("neo-tree").setup({})

      require("toggleterm").setup({ open_mapping = [[<c-\>]] })
      function _G.set_terminal_keymaps()
        local opts = { buffer = 0 }
        vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts)
        vim.keymap.set("t", "jk", [[<C-\><C-n>]], opts)
        vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
        vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
        vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
        vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
        vim.keymap.set("t", "<C-w>", [[<C-\><C-n><C-w>]], opts)
      end
      vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")

      require("nvim-treesitter.configs").setup({
        ensure_installed = {},
        sync_install = false,
        auto_install = false,
        highlight = { enable = true },
      })
    '';
  };
}
