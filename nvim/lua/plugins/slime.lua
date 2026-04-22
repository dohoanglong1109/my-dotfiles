return {
  "jpalardy/vim-slime",
  init = function()
    vim.g.slime_target = "tmux"
    vim.g.slime_default_config = { socket_name = "default", target_pane = "{last}" }
    vim.g.slime_dont_ask_default = 1
    vim.g.slime_python_ipython = 1
    vim.g.slime_bracketed_paste = 1
  end,
  keys = {
    {
      "<leader>rb",
      function()
        -- 1. Xác định phạm vi block
        local start_line = vim.fn.search([[# %%]], "bnW")
        start_line = (start_line == 0) and 1 or start_line

        local end_line = vim.fn.search([[# %%]], "nW")
        end_line = (end_line == 0) and vim.fn.line("$") or (end_line - 1)

        -- 2. Lấy code và LỌC DÒNG TRỐNG
        local raw_lines = vim.api.nvim_buf_get_lines(0, start_line - 1, end_line, false)
        local filtered_lines = {}
        for _, line in ipairs(raw_lines) do
          -- %S kiểm tra xem dòng có chứa bất kỳ ký tự nào KHÔNG PHẢI khoảng trắng không
          if line:match("%S") then
            table.insert(filtered_lines, line)
          end
        end

        -- 3. Gửi code đã lọc sang Tmux
        if #filtered_lines > 0 then
          local text = table.concat(filtered_lines, "\n") .. "\n"
          vim.fn["slime#send"](text)
        end

        -- 4. Nhảy xuống block tiếp theo (Giữ nguyên logic thông minh của cậu)
        local next_divider = vim.fn.search([[# %%]], "W")
        if next_divider == 0 then
          vim.cmd("normal! G")
          vim.api.nvim_put({ "", "# %%", "" }, "l", true, true)
          vim.cmd("normal! j")
        else
          vim.api.nvim_win_set_cursor(0, { next_divider + 1, 0 })
        end
      end,
      desc = "Run Block & Clean Jump",
    },
    { "<leader>rr", "<Plug>SlimeLineSend", desc = "Run Line" },
    { "<leader>rv", ":SlimeSend<CR>", mode = "v", desc = "Run Selection" },
  },
}
