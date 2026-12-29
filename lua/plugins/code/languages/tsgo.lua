return {
  cmd = function(dispatchers, config)
    -- TypeScript 7 ships the language server inside `tsc`
    local from = vim.api.nvim_buf_get_name(0)
    for dir in vim.fs.parents(from) do
      local bin = dir .. '/node_modules/.bin/tsc'
      if vim.fn.executable(bin) == 1 then
        return vim.lsp.rpc.start({ bin, '--lsp', '--stdio' }, dispatchers, { cwd = config.root_dir })
      end
    end
    return vim.lsp.rpc.start({ 'tsgo', '--lsp', '--stdio' }, dispatchers)
  end,
}
