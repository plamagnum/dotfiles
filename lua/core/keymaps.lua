-- ============================================================================
-- Комбінації клавіш
-- ============================================================================

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ============================================================================
-- Загальні
-- ============================================================================

-- Швидке збереження
keymap("n", "<leader>w", ":w<CR>", opts)
keymap("n", "<leader>q", ":q<CR>", opts)
keymap("n", "<leader>x", ":x<CR>", opts)

-- Збереження по F2 у будь-якому режимі (режим не змінюється)
keymap({ "n", "i", "v" }, "<F2>", "<cmd>w<CR>", { silent = true, desc = "Save file" })

-- Очистити підсвічування пошуку
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)

-- Краща навігація при переносі рядків
keymap("n", "j", "gj", opts)
keymap("n", "k", "gk", opts)

-- Переміщення виділеного тексту
keymap("v", "J", ":m '>+1<CR>gv=gv", opts)
keymap("v", "K", ":m '<-2<CR>gv=gv", opts)

-- Залишатись у візуальному режимі при зміні відступів
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Вставка без заміни буфера (у Neovim `P` у візуальному режимі не копіює замінений текст)
keymap("x", "p", "P", opts)

-- ============================================================================
-- Навігація між вікнами
-- ============================================================================

keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Зміна розміру вікон
keymap("n", "<C-Up>", ":resize +2<CR>", opts)
keymap("n", "<C-Down>", ":resize -2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- ============================================================================
-- Навігація між буферами
-- ============================================================================

keymap("n", "<S-l>", ":bnext<CR>", opts)
keymap("n", "<S-h>", ":bprevious<CR>", opts)
keymap("n", "<leader>bd", ":bdelete<CR>", opts)

-- ============================================================================
-- Файловий провідник
-- ============================================================================

keymap("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", opts)
keymap("n", "<leader>E", "<cmd>NvimTreeFocus<CR>", opts)

-- ============================================================================
-- Telescope
-- ============================================================================

keymap("n", "<leader>ff", ":Telescope find_files<CR>", opts)
keymap("n", "<leader>fg", ":Telescope live_grep<CR>", opts)
keymap("n", "<leader>fb", ":Telescope buffers<CR>", opts)
keymap("n", "<leader>fh", ":Telescope help_tags<CR>", opts)
keymap("n", "<leader>fr", ":Telescope oldfiles<CR>", opts)
keymap("n", "<leader>fc", ":Telescope colorscheme<CR>", opts)
keymap("n", "<leader>fm", ":Telescope marks<CR>", opts)

-- ============================================================================
-- Діагностика (LSP-комбінації задаються в plugins/lsp.lua через LspAttach)
-- ============================================================================

keymap("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, opts)
keymap("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)
keymap("n", "<leader>dd", vim.diagnostic.open_float, opts)
keymap("n", "<leader>dl", vim.diagnostic.setloclist, opts)

-- ============================================================================
-- Git (Gitsigns)
-- ============================================================================

keymap("n", "<leader>gb", ":Gitsigns blame_line<CR>", opts)
keymap("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", opts)
keymap("n", "<leader>gr", ":Gitsigns reset_hunk<CR>", opts)
keymap("n", "]g", ":Gitsigns next_hunk<CR>", opts)
keymap("n", "[g", ":Gitsigns prev_hunk<CR>", opts)

-- ============================================================================
-- Trouble (Діагностика)
-- ============================================================================

keymap("n", "<leader>tt", "<cmd>Trouble diagnostics toggle<CR>", opts)
keymap("n", "<leader>tw", "<cmd>Trouble diagnostics toggle<CR>", opts)
keymap("n", "<leader>td", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", opts)
keymap("n", "<leader>tq", "<cmd>Trouble qflist toggle<CR>", opts)

-- ============================================================================
-- Коментарі
-- ============================================================================

keymap("n", "<leader>/", "gcc", { remap = true, silent = true })
keymap("x", "<leader>/", "gc", { remap = true, silent = true })

-- ============================================================================
-- Термінал
-- ============================================================================

keymap("n", "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", opts)
keymap("n", "<leader>th", ":ToggleTerm direction=horizontal<CR>", opts)
keymap("n", "<leader>tv", ":ToggleTerm direction=vertical size=80<CR>", opts)

-- Вихід з термінального режиму (подвійний Esc, щоб одиночний працював у lazygit, fzf тощо)
keymap("t", "<Esc><Esc>", "<C-\\><C-n>", opts)
keymap("t", "<C-h>", "<C-\\><C-n><C-w>h", opts)
keymap("t", "<C-j>", "<C-\\><C-n><C-w>j", opts)
keymap("t", "<C-k>", "<C-\\><C-n><C-w>k", opts)
keymap("t", "<C-l>", "<C-\\><C-n><C-w>l", opts)