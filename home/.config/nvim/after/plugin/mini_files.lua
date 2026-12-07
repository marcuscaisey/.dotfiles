local ok, mini_files = pcall(require, 'mini.files')
if not ok then
    return
end

mini_files.setup({})

vim.keymap.set('n', '-', '<Cmd>lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<CR>')
vim.keymap.set('n', 'g-', '<Cmd>lua MiniFiles.open(vim.fs.root(0, ".git"))<CR>')

vim.api.nvim_create_autocmd('User', {
    group = vim.api.nvim_create_augroup('my.mini.files.fzf_mappings'),
    desc = 'Add mappings to open FzfLua files and live_grep from the currently focused directory',
    pattern = 'MiniFilesBufferCreate',
    callback = function(args)
        local buf = args.data.buf_id

        vim.keymap.set('n', '<C-P>', function()
            local state = assert(MiniFiles.get_explorer_state())
            local cwd = state.branch[state.depth_focus]
            local fzf = require('fzf-lua')
            MiniFiles.close()
            fzf.files({ cwd = cwd })
        end, { buf = buf })

        vim.keymap.set('n', '<C-G>', function()
            local state = assert(MiniFiles.get_explorer_state())
            local cwd = state.branch[state.depth_focus]
            local fzf = require('fzf-lua')
            MiniFiles.close()
            fzf.live_grep({ cwd = cwd })
        end, { buf = buf })
    end,
})
