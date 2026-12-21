-- ============================================================================
-- Автоматичні команди
-- ============================================================================

local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Група для загальних автокоманд
local general = augroup("General", { clear = true })

-- Підсвічування при копіюванні
autocmd("TextYankPost", {
    group = general,
    callback = function()
        (vim.hl or vim.highlight).on_yank({ higroup = "IncSearch", timeout = 200 })
    end,
})

-- Видалення пробілів в кінці рядків при збереженні
-- (keeppatterns — щоб не перезаписувати останній пошук; позиція курсору зберігається)
autocmd("BufWritePre", {
    group = general,
    callback = function(args)
        -- У markdown два пробіли в кінці рядка означають перенос
        if vim.bo[args.buf].filetype == "markdown" or not vim.bo[args.buf].modifiable then
            return
        end
        local view = vim.fn.winsaveview()
        vim.cmd([[keeppatterns %s/\s\+$//e]])
        vim.fn.winrestview(view)
    end,
})

-- Автоматичне форматування при збереженні
-- Якщо підключено none-ls з форматером — використовується лише він,
-- щоб файл не форматувався двічі (наприклад, ts_ls + prettier).
autocmd("BufWritePre", {
    group = general,
    pattern = { "*.lua", "*.py", "*.js", "*.ts", "*.jsx", "*.tsx", "*.go", "*.rs" },
    callback = function(args)
        local clients = vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/formatting" })
        if #clients == 0 then
            return
        end
        local has_null_ls = vim.iter(clients):any(function(c) return c.name == "null-ls" end)
        vim.lsp.buf.format({
            bufnr = args.buf,
            async = false,
            timeout_ms = 2000,
            filter = function(client)
                return not has_null_ls or client.name == "null-ls"
            end,
        })
    end,
})

-- Відновлення позиції курсору при відкритті файлу
autocmd("BufReadPost", {
    group = general,
    callback = function(args)
        if vim.bo[args.buf].filetype == "gitcommit" then
            return
        end
        local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
        local lcount = vim.api.nvim_buf_line_count(args.buf)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- Автоматичне закриття nvim-tree, якщо це останнє вікно
autocmd("BufEnter", {
    group = general,
    callback = function()
        if vim.fn.winnr("$") == 1 and vim.bo.filetype == "NvimTree" then
            vim.cmd("quit")
        end
    end,
})

-- Налаштування для певних типів файлів
autocmd("FileType", {
    group = general,
    pattern = { "html", "css", "javascript", "typescript", "javascriptreact", "typescriptreact", "json", "yaml", "xml" },
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
    end,
})
