-- Makes `nvim -d <dir> <dir>` open a directory diff (used by jj's diff editor and git difftool -d)
vim.cmd.packadd('nvim.difftool')

--- Returns the DiffTool quickfix entry whose right side is the current buffer, or nil when
--- not in a DiffTool session or the cursor is not in the right window.
---
--- Relies on the bundled difftool's quickfix shape: title 'DiffTool' and
--- `user_data.left` / `user_data.right` paths on each entry.
local function current_right_entry()
  local list = vim.fn.getqflist({ title = 1, idx = 0, items = 1 })
  if list.title ~= 'DiffTool' then
    return nil
  end

  local entry = list.items[list.idx]
  local paths = entry and entry.user_data
  if type(paths) ~= 'table' or not paths.right then
    return nil
  end

  -- The difftool resolves symlinks in its paths for the `diff` method, so compare resolved paths
  local current = vim.fn.resolve(vim.api.nvim_buf_get_name(0))
  if vim.fn.resolve(paths.right) ~= current then
    return nil
  end
  return entry
end

--- Makes the right side of the current file match the left side: a file-level `do`.
--- For an added file the right file is deleted; `:w` brings it back from the buffer.
local function reset_file_to_left()
  local entry = current_right_entry()
  if not entry then
    vim.notify('Not in the right window of a DiffTool file', vim.log.levels.WARN)
    return
  end
  local paths = entry.user_data

  -- Modified or deleted: the left file exists, so take all of it. For a deleted file this
  -- fills the empty right buffer, and saving recreates the file. The range starts at line 0
  -- because `%` (1,$) misses a hunk above the first line: always the case in an empty buffer,
  -- and in a modified file whose first lines were removed.
  if vim.fn.filereadable(paths.left) == 1 then
    vim.cmd('0,$diffget')
    return
  end

  -- Added: there is no left content to take, and an emptied file would still count as added,
  -- so the file itself has to go. The buffer stays (wiping it would close the window and tear
  -- down the layout), but marked unmodified so that `:wqa` does not write the file back.
  if vim.fn.delete(paths.right) ~= 0 then
    vim.notify('Failed to delete ' .. paths.right, vim.log.levels.ERROR)
    return
  end
  vim.bo.modified = false
  vim.notify('Removed ' .. paths.rel .. ' from the right side')
end

vim.keymap.set('n', '<leader>do', reset_file_to_left, { desc = 'DiffTool: reset file to left' })
