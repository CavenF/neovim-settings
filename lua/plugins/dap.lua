-- 断点调试（VSCode 的 F5 / F10 / F11）：JS/TS + Python
return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },
    -- 按 F5 时才加载，不在启动时占时间
    keys = {
      {
        "<F5>",
        function()
          require("dap").continue()
        end,
        desc = "继续/启动调试",
      },
      {
        "<F10>",
        function()
          require("dap").step_over()
        end,
        desc = "单步跳过",
      },
      {
        "<F11>",
        function()
          require("dap").step_into()
        end,
        desc = "单步进入",
      },
      {
        "<F7>",
        function()
          require("dap").step_out()
        end,
        desc = "单步跳出",
      },
      {
        "<leader>db",
        function()
          require("dap").toggle_breakpoint()
        end,
        desc = "切换断点",
      },
      {
        "<leader>dB",
        function()
          require("dap").set_breakpoint(vim.fn.input("条件断点: "))
        end,
        desc = "条件断点",
      },
      {
        "<leader>du",
        function()
          require("dapui").toggle()
        end,
        desc = "开关调试面板",
      },
      {
        "<leader>dr",
        function()
          require("dap").repl.toggle()
        end,
        desc = "开关 REPL",
      },
      {
        "<leader>dx",
        function()
          require("dap").terminate()
        end,
        desc = "结束调试",
      },
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")
      dapui.setup({})
      require("nvim-dap-virtual-text").setup({})

      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      -- ---------- JS / TS ----------
      local js_debug = vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js"
      dap.adapters["pwa-node"] = {
        type = "server",
        host = "127.0.0.1",
        port = "${port}",
        executable = {
          command = "node",
          args = { js_debug, "${port}" },
        },
      }
      for _, lang in ipairs({ "javascript", "typescript", "javascriptreact", "typescriptreact" }) do
        dap.configurations[lang] = {
          {
            type = "pwa-node",
            request = "launch",
            name = "启动当前文件",
            program = "${file}",
            cwd = "${workspaceFolder}",
          },
          {
            type = "pwa-node",
            request = "attach",
            name = "附加到进程",
            processId = require("dap.utils").pick_process,
            cwd = "${workspaceFolder}",
          },
        }
      end

      -- ---------- Python ----------
      local debugpy = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
      dap.adapters.python = function(cb, config)
        if config.request == "attach" then
          local port = (config.connect or config).port
          local host = (config.connect or config).host or "127.0.0.1"
          cb({
            type = "server",
            port = assert(port, "`connect.port` is required"),
            host = host,
            options = { source_filetype = "python" },
          })
        else
          cb({ type = "executable", command = debugpy, args = { "-m", "debugpy.adapter" } })
        end
      end
      dap.configurations.python = {
        {
          type = "python",
          request = "launch",
          name = "启动当前文件",
          program = "${file}",
          console = "integratedTerminal",
        },
      }

      -- 键位统一放在顶层 keys 里（lazy 会在首次按键时才加载 dap）
    end,
  },

  -- 用 Mason 装 debug adapter（js-debug / debugpy）
  {
    "jay-babu/mason-nvim-dap.nvim",
    event = "VeryLazy",
    dependencies = { "williamboman/mason.nvim", "mfussenegger/nvim-dap" },
    opts = {
      ensure_installed = { "js-debug-adapter", "debugpy" },
      handlers = {},
    },
  },
}
