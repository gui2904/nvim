require("oil").setup({
  default_file_explorer = true,
  delete_to_trash = false,
  prompt_save_on_select_new_entry = true,
  cleanup_delay_ms = 2000,
  watch_for_changes = false,
  view_options = {
    show_hidden = true,
    natural_order = "fast",
  },
  keymaps = {
    ["<CR>"] = "actions.select",      -- open file/enter dir
    ["g"] = "actions.refresh",        -- refresh like dired
    ["H"] = "actions.toggle_hidden",  -- toggle dotfiles
    ["h"] = "actions.parent",          -- go up (like dired)
    ["l"] = "actions.select",          -- enter dir / open file
  },
  preview_win = {
    -- Whether the preview window is automatically updated when the cursor is moved
    update_on_cursor_moved = true,
    -- How to open the preview window "load"|"scratch"|"fast_scratch"
    preview_method = "fast_scratch",
    -- A function that returns true to disable preview on a file e.g. to avoid lag
    disable_preview = function(filename)
      return false
    end,
    -- Window-local options to use for preview window buffers
    win_options = {},
  },
})
