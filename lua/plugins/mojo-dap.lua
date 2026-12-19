return {
  "mfussenegger/nvim-dap",
  config = function()
    local dap = require "dap"
    dap.adapters["mojo-lldb"] = {
      type = "executable",
      command = "mojo-lldb-dap",
      args = {},
    }

    dap.configurations.mojo = {
      {
        type = "mojo-lldb",
        request = "launch",
        name = "Build and debug file",
        program = "${file}",
        cwd = "${workspaceFolder}",
      },
      {
        name = "Debug a Mojo binary",
        type = "mojo",
        request = "launch",
        program = function() return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file") end,
        args = {}, -- provide arguments if needed
        cwd = "${workspaceFolder}",
        stopAtBeginningOfMainSubprogram = false,
      },
      {
        name = "Select and attach to process",
        type = "mojo",
        request = "attach",
        program = function() return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file") end,
        pid = function()
          local name = vim.fn.input "Executable name (filter): "
          return require("dap.utils").pick_process { filter = name }
        end,
        cwd = "${workspaceFolder}",
      },
    }
  end,
}
