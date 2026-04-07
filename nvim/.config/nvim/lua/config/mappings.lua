vim.g.mapleader = ' ' -- Leader key
--Neotree
vim.keymap.set ('n', '<leader>n', ':Neotree<CR>', {noremap = true})

vim.keymap.set('i', 'jk', '<Esc>', { noremap = true }) -- 
vim.keymap.set('n', ',<Space>', ':nohlsearch<CR>', { noremap = true }) -- ,space - Отключает подсветку когда результат найден
--vim.keymap.set('n', 'w', 'gT', { noremap = true }) -- Переключение вкладок
--vim.keymap.set('n', 'e', 'gt', { noremap = true })
--vim.keymap.set('n', 'gw', ':bp|bd #<CR>', { noremap = true, silent = true })--Переключение на другой буферии закроет текущий

--vim.keymap.set('n', "<leader>t", ":tabnew<CR>", {noremap = true})
--vim.keymap.set('n', "<leader>e", ":tabnext<CR>", {noremap = true})
--vim.keymap.set('n', "<leader>w", ":tabprevious<CR>", {noremap = true})
--- Telescope
vim.keymap.set('n', '<leader>f', ':Telescope find_files<CR>', { noremap = true })--Запуск телескопа для поска файлов
vim.keymap.set('n', '<leader>fg', ':Telescope live_grep<CR>', { noremap = true }) --Запуск поиска через ripgrep
-- Bufffers (TABS)
--
vim.keymap.set('n', '<leader>e', ':bn<CR>' ) --next tab
vim.keymap.set('n', '<leader>w', ':bp<CR>' ) -- Prev tab
vim.keymap.set('n', '<leader>x', ':bd<CR>' ) --close buffer
--- Перемешеняи между окнами

vim.keymap.set('n', '<leader>wh', ':wincmd h<CR>' ) -- Влево
vim.keymap.set('n', '<leader>wj', ':wincmd j<CR>' ) -- Вниз 
vim.keymap.set('n', '<leader>wk', ':wincmd k<CR>' ) -- Вверх
vim.keymap.set('n', '<leader>wl', ':wincmd l<CR>' ) -- Вправо

vim.keymap.set('n', '<leader>mp', ':MarkdonwPreviewToggle <CR>' )


