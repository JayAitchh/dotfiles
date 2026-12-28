vim.api.nvim_create_user_command('LspLog', function()
  vim.cmd(string.format('tabnew %s', vim.lsp.get_log_path()))
end, {
  desc = 'Opens the Nvim LSP client log.',
})

vim.api.nvim_create_user_command('LspInfo', ':checkhealth vim.lsp', { desc = 'Alias to `:checkhealth vim.lsp`' })

vim.api.nvim_create_user_command('Open', function()
    local path
    if vim.bo.filetype == 'oil' then
        path = require('oil').get_current_dir()
    else
        path = vim.api.nvim_buf_get_name(0)
    end

    if path and path ~= '' then
        vim.ui.open(path)
    end
end, {})

vim.cmd([[cnoreabbrev <expr> open getcmdtype() ==# ':' && getcmdline() ==# 'open' ? 'Open' : 'open']])
