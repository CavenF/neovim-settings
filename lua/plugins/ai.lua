-- 行内 AI 补全（类似 IDEA 的灰色 ghost text）
-- 现在只留位置，不接服务商。填 key 后自动生效：
--   1) export DEEPSEEK_API_KEY=sk-xxxx   （只写环境变量名，不要把 key 写进配置）
--   2) 重开 nvim
-- 换其他兼容 OpenAI 的服务时，改 MINUET_ENDPOINT / MINUET_MODEL 环境变量即可。
return {
  {
    "milanglacier/minuet-ai.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = "InsertEnter",
    config = function()
      local has_key = vim.env.DEEPSEEK_API_KEY ~= nil and vim.env.DEEPSEEK_API_KEY ~= ""

      require("minuet").setup({
        provider = "openai_fim_compatible",
        provider_options = {
          openai_fim_compatible = {
            model = vim.env.MINUET_MODEL or "deepseek-chat",
            end_point = vim.env.MINUET_ENDPOINT or "https://api.deepseek.com/beta/completions",
            api_key = "DEEPSEEK_API_KEY", -- minuet 要的是环境变量名，不是 key 本身
            name = "DeepSeek",
            stream = true,
          },
        },
        -- 没配 key 时不自动请求，避免每次输入都报错
        virtualtext = {
          auto_trigger_ft = has_key and { "*" } or {},
          keymap = {
            accept = "<A-A>",       -- 接受整段建议
            accept_line = "<A-a>",  -- 接受一行
            accept_word = "<A-w>",  -- 接受一个词
            prev = "<A-[>",
            next = "<A-]>",
            dismiss = "<A-e>",      -- 丢弃建议
          },
        },
        notify = has_key and "warn" or false,
      })

      if not has_key then
        vim.schedule(function()
          vim.notify(
            "行内 AI 补全已装好但未启用：设置 DEEPSEEK_API_KEY 环境变量后重开 Neovim 即可。",
            vim.log.levels.INFO,
            { title = "minuet-ai" }
          )
        end)
      end
    end,
  },
}
