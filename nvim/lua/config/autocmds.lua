-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("HighlightYankText", { clear = true }),
    callback = function()
        vim.hl.hl_op()
    end,
})

-- Configure comment continuation for o, O and <CR>.
vim.api.nvim_create_autocmd("BufEnter", {
    group = vim.api.nvim_create_augroup("NoAutoComment", { clear = true }),
    callback = function()
        vim.opt_local.formatoptions:remove("o")
        vim.opt_local.formatoptions:append("r")
    end,
})

-- Auto Save
vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged", "CursorHoldI" }, {
    group = vim.api.nvim_create_augroup("AutoSave", { clear = true }),
    callback = function(ev)
        local buf = ev.buf
        vim.schedule(function()
            if not vim.api.nvim_buf_is_loaded(buf) then
                return
            end

            local opts = vim.bo[buf]
            if not opts.modified or vim.api.nvim_buf_get_name(buf) == "" then
                return
            end
            if opts.buftype ~= "" or opts.filetype == "oil" or opts.readonly or not opts.modifiable then
                return
            end

            vim.api.nvim_buf_call(buf, function()
                vim.cmd("silent update")
            end)
        end)
    end,
})

-- Wrap and check for spell in text filetypes
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("AutoWrap", { clear = true }),
    pattern = { "text", "tex", "plaintex", "typst", "gitcommit", "markdown" },
    callback = function()
        vim.opt_local.wrap = true
        -- vim.opt_local.spell = true
    end,
})

-- Auto create dir when saving a file, in case some intermediate directory does not exist
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
    group = vim.api.nvim_create_augroup("AutoCreateDir", { clear = true }),
    callback = function(event)
        if event.match:match("^%w%w+:[\\/][\\/]") then
            return
        end
        local file = vim.uv.fs_realpath(event.match) or event.match
        vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
    end,
})

-- Treesitter
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("Treesitter", { clear = true }),
    callback = function(ev)
        local parser = vim.treesitter.get_parser(ev.buf)
        if not parser then
            return
        end

        vim.treesitter.start(ev.buf)
        local win = vim.wo[0][0]
        if win.foldexpr ~= "v:lua.vim.lsp.foldexpr()" then
            win.foldmethod = "expr"
            win.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        end
        if vim.treesitter.query.get(parser:lang(), "indents") then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})

-- Lsp on_attach
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("OnLspAttach", { clear = true }),
    callback = function(args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        local bufnr = args.buf

        -- Exclude copilot
        if client.name == "copilot" then
            return
        end

        -- Keymap
        -- vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buf = bufnr, desc = "vim.lsp.buf.definition()" })
        -- vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buf = bufnr, desc = "vim.lsp.buf.implementation()" })
        -- vim.keymap.set("n", "gr", vim.lsp.buf.references, { buf = bufnr, desc = "vim.lsp.buf.references()" })
        -- vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { buf = bufnr, desc = "vim.lsp.buf.declaration()" })
        vim.keymap.set("n", "gl", vim.diagnostic.open_float, { buf = bufnr, desc = "vim.diagnostic.open_float()" })
        vim.keymap.set("n", "gK", vim.lsp.buf.signature_help, { buf = bufnr, desc = "vim.lsp.buf.signature_help()" })

        -- vim.keymap.set("n", "K", vim.lsp.buf.hover, { buf = bufnr, desc = "vim.lsp.buf.hover()" })

        -- vim.keymap.set("n", "<leader>f", function()
        --     vim.lsp.buf.format({ async = true })
        -- end, { buf = bufnr, desc = "vim.lsp.buf.format()" })
        -- vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buf = bufnr, desc = "vim.lsp.buf.rename()" })
        -- vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buf = bufnr, desc = "vim.lsp.buf.code_action()" })

        -- Highlight symbol under cursor
        if client:supports_method("textDocument/documentHighlight", bufnr) then
            vim.cmd([[
                hi! LspReferenceRead cterm=bold ctermbg=Grey guibg='#5C5C5C'
                hi! LspReferenceText cterm=bold ctermbg=Grey guibg='#5C5C5C'
                hi! LspReferenceWrite cterm=bold ctermbg=Grey guibg='#5C5C5C'
            ]])
            local group = vim.api.nvim_create_augroup("LspDocumentHighlight", { clear = false })
            vim.api.nvim_clear_autocmds({
                group = group,
                buf = bufnr,
            })
            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                group = group,
                buf = bufnr,
                callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
                group = group,
                buf = bufnr,
                callback = vim.lsp.buf.clear_references,
            })
        end

        -- Inlay Hint Enabled
        if client:supports_method("textDocument/inlayHint", bufnr) then
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
        end

        -- Use LSP-provided folding
        if client:supports_method("textDocument/foldingRange", bufnr) then
            vim.wo[0][0].foldmethod = "expr"
            vim.wo[0][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
        end

        -- Show line diagnostics automatically in hover window
        -- vim.api.nvim_create_autocmd("CursorHold", {
        --     buf = bufnr,
        --     callback = function()
        --         vim.diagnostic.open_float(nil, {
        --             focusable = false,
        --             close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
        --             border = "rounded",
        --             source = "always",
        --             scope = "cursor",
        --         })
        --     end,
        -- })
    end,
})
