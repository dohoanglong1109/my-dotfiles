return {
  "jpalardy/vim-slime",
  init = function()
    vim.g.slime_target = "tmux"
    -- Tự động gửi code vào pane (ô) vừa thao tác gần nhất
    vim.g.slime_default_config = { socket_name = "default", target_pane = "{last}" }
    vim.g.slime_dont_ask_default = 1
    -- Kích hoạt chế độ dán theo khối cho Python/IPython
    vim.g.slime_python_ipython = 1
    -- Sử dụng bracketed paste mode để bảo toàn các dòng trống và thụt đầu dòng
    vim.g.slime_bracketed_paste = 1
  end,
  keys = {
    -- Workflow: Chạy block # %% và nhảy xuống
    {
      "<leader>rb",
      function()
        local start_line = vim.fn.search([[# %%]], "bnW")
        if start_line == 0 then
          start_line = 1
        end
        local end_line = vim.fn.search([[# %%]], "nW")
        if end_line == 0 then
          end_line = vim.fn.line("$")
        else
          end_line = end_line - 1
        end

        vim.fn["slime#send_range"](start_line, end_line)

        -- Nhảy xuống block tiếp theo
        local next_divider = vim.fn.search([[# %%]], "W")
        if next_divider == 0 then
          vim.cmd("normal! G")
          vim.api.nvim_put({ "", "# %%", "" }, "l", true, true)
          vim.cmd("normal! j")
        else
          vim.api.nvim_win_set_cursor(0, { next_divider + 1, 0 })
        end
      end,
      desc = "Run Block & Jump",
    },
    { "<leader>rr", "<Plug>SlimeLineSend", desc = "Run Line" },
    {
      "<leader>rv",
      ":SlimeSend<CR>",
      mode = "v",
      desc = "Run Selection",
    },
  },
}
