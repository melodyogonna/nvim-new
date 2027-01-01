return {
  {
    "AstroNvim/astrocore",
    opts = {
      mappings = {
        -- first key is the mode
        n = {
          -- second key is the lefthand side of the map
          -- mappings seen under group name "Buffer"
          -- Vim test
          ["<leader>tt"] = { "<cmd>Neotest run<cr>", desc = "Test nearest" },
          ["<leader>tb"] = { "<cmd>Neotest run file<cr>", desc = "Test Buffer" },
          ["<leader>ts"] = { function() require("neotest").run.run { suite = true } end, desc = "Test suite" },
          ["<leader>tl"] = { "<cmd>Neotest run last<cr>", desc = "Test last" },
          ["<leader>to"] = { "<cmd>Neotest output<cr>", desc = "Test output" },
          ["<leader>td"] = {
            function() require("neotest").run.run { strategy = "dap", suite = false } end,
            desc = "Test Nearest with debug",
          },
          ["<leader>ta"] = { "<cmd>Neotest attach<cr>", desc = "Test attach" },

          ["<C-b>"] = { "<cmd>Oil<cr>", desc = "Toggle Explorer" },

          -- Obsidian
          ["<leader>ow"] = { "<cmd>Obsidian workspace<cr>", desc = "Obsidian Workspace" },
          ["<leader>oo"] = { "<cmd>Obsidian quick_switch<cr>", desc = "Obsidian Open" },
          ["<leader>oi"] = { "<cmd>Obsidian template<cr>", desc = "Obsidian Insert template" },
          ["<leader>of"] = { "<cmd>Obsidian search<cr>", desc = "Obsidian Search" },
          ["<leader>od"] = { "<cmd>Obsidian today<cr>", desc = "Obsidian Daily" },
          ["<leader>ofd"] = { "<cmd>Obsidian dailies<cr>", desc = "Obsidian find dailies" },
          ["<leader>on"] = { "<cmd>Obsidian new<cr>", desc = "Obsidian New" },

          ["<leader>gg"] = { "<cmd>Neogit<cr>", desc = "Neogit Main Page" },
          -- quick save
          -- ["<C-s>"] = { ":w!<cr>", desc = "Save File" },  -- change description but the same command
          ["<leader>co"] = { "<cmd>copen<cr>", desc = "Open quickfix list" },
          ["<leader>ct"] = {
            function() Snacks.picker.todo_comments() end,
            desc = "Search TODOs (send to quickfix with <C-q>)",
          },
          -- Todo comments
          ["]t"] = { function() require("todo-comments").jump_next() end, desc = "Next todo comment" },
          ["[t"] = { function() require("todo-comments").jump_prev() end, desc = "Previous todo comment" },

          -- snacks picker
          ["<leader>ft"] = { function() Snacks.picker.todo_comments() end, desc = "Search TODOs" },
        },
        t = {
          -- setting a mapping to false will disable it
          -- ["<esc>"] = false,
          ["<C-o>"] = { "<C-\\><C-n>", desc = "Normal mode term" },
        },
        v = {
          ["<leader>fc"] = {
            function() Snacks.picker.grep() end,
            desc = "Search selection under cursor",
          },
        },
      },
    },
  },
}
