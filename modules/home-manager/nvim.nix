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
      pkgs.vimPlugins.nvim-autopairs
      pkgs.vimPlugins.nvim-comment
      pkgs.vimPlugins.toggleterm-nvim
      pkgs.vimPlugins.auto-save-nvim
      pkgs.vimPlugins.markdown-preview-nvim
      pkgs.vimPlugins.mason-nvim
      pkgs.vimPlugins.lsp-progress-nvim
      pkgs.vimPlugins.nvim-notify
      pkgs.vimPlugins.noice-nvim
      pkgs.vimPlugins.which-key-nvim
    ];
    initLua = ''
      -- 1. Базовые настройки
      vim.opt.mouse = "a"
      vim.opt.encoding = "utf-8"
      vim.opt.fileencoding = "utf-8"
      vim.opt.number = true
      vim.opt.relativenumber = true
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

      -- 2. Горячие клавиши (описания подхватывает which-key)
      vim.g.mapleader = " "
      require("which-key").setup({})
      require("which-key").add({
        { "<leader>m", group = "Markdown" },
        { "<leader>r", group = "LSP" },
      })

      vim.keymap.set("n", "<leader>b", function() require("which-key").show({ keys = "<leader>" }) end, { noremap = true, desc = "Показать бинды с лидером" })
      vim.keymap.set("n", "<leader>n", ":Neotree<CR>", { noremap = true, desc = "Открыть Neotree" })
      vim.keymap.set("i", "jj", "<Esc>", { noremap = true, desc = "Выйти из режима вставки" })
      vim.keymap.set("n", "jk", ":nohlsearch<CR>", { noremap = true, desc = "Снять подсветку поиска" })
      vim.keymap.set("n", "<leader>f", ":Telescope find_files<CR>", { noremap = true, desc = "Найти файлы" })
      vim.keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>", { noremap = true, desc = "Поиск по тексту в файлах" })
      vim.keymap.set("n", "<leader>e", ":bn<CR>", { desc = "Следующий буфер" })
      vim.keymap.set("n", "<leader>w", ":bp<CR>", { desc = "Предыдущий буфер" })
      vim.keymap.set("n", "<leader>x", ":bd<CR>", { desc = "Закрыть буфер" })
      vim.keymap.set("n", "<leader>wh", ":wincmd h<CR>", { desc = "Окно слева" })
      vim.keymap.set("n", "<leader>wj", ":wincmd j<CR>", { desc = "Окно снизу" })
      vim.keymap.set("n", "<leader>wk", ":wincmd k<CR>", { desc = "Окно сверху" })
      vim.keymap.set("n", "<leader>wl", ":wincmd l<CR>", { desc = "Окно справа" })
      vim.keymap.set("n", "<leader>mp", ":MarkdownPreviewToggle<CR>", { desc = "Предпросмотр Markdown" })

      -- 3. Настройка плагинов (Автопары, Буферы)
      require("nvim-autopairs").setup({})
      require("bufferline").setup({
        options = {
          buffer_close_icon = "",
          mode = "buffers",
          offsets = {{ filetype = "neo-tree", text = "File Explorer", separator = true, padding = 1 }},
          diagnostics = "nvim_lsp",
          indicator = { icon = "  ", style = "icon" },
        }
      })

      -- 4. Автодополнение (CMP)
      local cmp = require("cmp")
      cmp.setup({
        snippet = { expand = function(args) require("luasnip").lsp_expand(args.body) end },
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
        }),
        sources = cmp.config.sources({ { name = "nvim_lsp" }, { name = "luasnip" } }, { { name = "buffer" } })
      })

      require("nvim_comment").setup({ line_mapping = "<leader>cl", operator_mapping = "<leader>c" })
      require("which-key").add({
        { "<leader>cl", desc = "Закомментировать строку" },
        { "<leader>c", desc = "Комментировать движение/выделение" },
      })

      -- 5. LSP Настройка (Новое Native API для Neovim 0.12+)

      -- Назначаем глобальные бинды для LSP через стандартное событие LspAttach ядра
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local bufnr = args.buf
          local function lsp_opts(desc)
            return { buffer = bufnr, noremap = true, silent = true, desc = desc }
          end
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, lsp_opts("Переход к определению"))
          vim.keymap.set("n", "K", vim.lsp.buf.hover, lsp_opts("Подсказка по символу"))
          vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, lsp_opts("Переименовать символ"))
          vim.keymap.set("n", "gr", vim.lsp.buf.references, lsp_opts("Ссылки на символ"))
          if vim.bo[bufnr].filetype == "nix" then
            vim.keymap.set("n", "<leader>nf", function()
              local ok, err = pcall(vim.lsp.buf.format, { bufnr = bufnr, async = false })
              if not ok then
                vim.notify("Ошибка форматирования Nix: " .. tostring(err), vim.log.levels.ERROR, { title = "Nix" })
              end
            end, lsp_opts("Форматировать Nix (nixfmt)"))
          end
        end,
      })

      -- Получаем дефолтные реквесты от cmp_nvim_lsp
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Прописываем общие capabilities для абсолютно ВСЕХ серверов одной строкой
      vim.lsp.config("*", { capabilities = capabilities })

      -- Передаем настройки и активируем нужные серверы через нативное API Neovim
      vim.lsp.enable("pyright")
      vim.lsp.enable("ts_ls")

      -- 6. Оформление (Lualine)
      require("lualine").setup({
        options = { theme = "gruvbox", section_separators = { left = "", right = "" } },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff" },
          lualine_z = { "location" }
        }
      })

      -- 7. Терминал и Настройки окружения
      require("toggleterm").setup({ open_mapping = [[<leader>t]] })
      require("which-key").add({
        { "<leader>t", desc = "Открыть/скрыть терминал" },
      })

      function _G.set_terminal_keymaps()
        vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], { buffer = 0, desc = "Выйти из терминала" })
        vim.keymap.set('t', 'jk', [[<C-\><C-n>]], { buffer = 0, desc = "Выйти из терминала" })
      end
      vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')

      require("neo-tree").setup({})

      -- 8. Командная строка плашкой (как в LazyVim / noice.nvim)
      require("notify").setup({
        background_colour = "#1d2021", -- под фон Gruvbox
        stages = "fade",
        timeout = 2500,
      })

      require("noice").setup({
        lsp = {
          override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
            ["vim.lsp.util.stylize_markdown"] = true,
            ["cmp.entry.get_documentation"] = true,
          },
        },
        routes = {
          {
            filter = {
              event = "msg_show",
              any = {
                { find = "%d+L, %d+B" },
                { find = "; after #%d+" },
                { find = "; before #%d+" },
              },
            },
            view = "mini",
          },
        },
        presets = {
          bottom_search = true,          -- поиск / и ? оставляем внизу
          command_palette = true,        -- командная строка и автодополнение в одной плашке
          long_message_to_split = true,  -- длинные сообщения в отдельный сплит
        },
      })

      -- 9. Форматирование Nix через nixfmt (LSP nixd)
      vim.lsp.config("nixd", {
        settings = {
          nixd = {
            formatting = { command = { "nixfmt" } },
          },
        },
      })
      vim.lsp.enable("nixd")

      -- 10. Уведомления об ошибках Nix после выхода из insert-режима
      local function notify_nix_errors(bufnr)
        local diags = vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.ERROR })
        if #diags == 0 then return end
        local lines = {}
        for _, d in ipairs(diags) do
          lines[#lines + 1] = string.format("строка %d: %s", d.lnum + 1, d.message)
        end
        vim.notify(table.concat(lines, "\n"), vim.log.levels.ERROR, { title = "Nix" })
      end

      vim.api.nvim_create_autocmd("InsertLeave", {
        pattern = "*.nix",
        callback = function(args)
          local bufnr = args.buf
          vim.defer_fn(function()
            if vim.api.nvim_buf_is_valid(bufnr) then
              notify_nix_errors(bufnr)
            end
          end, 300)
        end,
      })
    '';
  };
}
