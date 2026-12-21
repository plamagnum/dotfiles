-- ============================================================================
-- Налаштування Treesitter (гілка `main` nvim-treesitter)
-- ============================================================================
-- На гілці `main` модуля nvim-treesitter.configs більше немає: плагін лише
-- встановлює парсери, а підсвічування, відступи та складання вмикаються
-- вбудованими засобами Neovim. Для встановлення парсерів потрібен
-- tree-sitter CLI (наприклад, `npm i -g tree-sitter-cli` або `cargo install tree-sitter-cli`).

local ts = require("nvim-treesitter")

ts.setup({})

local parsers = {
    "lua",
    "vim",
    "vimdoc",
    "query",
    "python",
    "javascript",
    "typescript",
    "tsx",
    "rust",
    "go",
    "c",
    "cpp",
    "html",
    "css",
    "json",
    "yaml",
    "toml",
    "bash",
    "markdown",
    "markdown_inline",
    "regex",
    "dockerfile",
    "gitignore",
}

-- Встановлює відсутні парсери асинхронно (уже встановлені пропускає)
ts.install(parsers)

-- Мови, для яких treesitter-відступи працюють гірше за стандартні
local no_ts_indent = { python = true, yaml = true }
local max_filesize = 100 * 1024 -- 100 KB

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
    callback = function(args)
        local buf = args.buf
        local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
        if not lang then
            return
        end

        -- Не вмикати для великих файлів
        local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
        if ok and stats and stats.size > max_filesize then
            return
        end

        -- Підсвічування (якщо парсер ще не встановлено — тихо пропускаємо)
        if not pcall(vim.treesitter.start, buf, lang) then
            return
        end

        -- Відступи (складання коду налаштоване в core/options.lua)
        if not no_ts_indent[lang] then
            vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
