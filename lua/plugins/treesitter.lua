-- Treesitter customizations are handled with AstroCore
-- as nvim-treesitter simply provides a download utility for parsers

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    treesitter = {
      highlight = true, -- enable/disable treesitter based highlighting
      indent = true, -- enable/disable treesitter based indentation
      auto_install = true, -- enable/disable automatic installation of detected languages
      ensure_installed = {
        "javascript",
        "typescript",
        "html",
        "htmldjango",
        "css",
        "vue",
        "python",
        "json",
        "go",
        "rust",
      }, -- add more arguments for adding more treesitter parsers
      textobjects = {
        select = {
          select_textobject = {
            ["af"] = { query = "@function.outer", desc = "Around function" },
            ["if"] = { query = "@function.inner", desc = "Innner function" },
            ["ac"] = { query = "@class.outer", desc = "Around class" },
            ["ic"] = { query = "@class.inner", desc = "Select inner part of a class region" },
            ["ii"] = { query = "@conditional.inner", desc = "Select inner conditional - inner if" },
            ["ai"] = { query = "@conditional.outer", desc = "Select outer conditional - outer if" },
            ["il"] = { query = "@loop.inner", desc = "Select inner loop" },
            ["al"] = { query = "@loop.outer", desc = "Select outer loop" },
          },
        },
        move = {
          goto_next_start = {
            ["]f"] = { query = "@function.outer", desc = "Next function start" },
            ["]c"] = { query = "@class.outer", desc = "Next class start" },
          },
          goto_next_end = {
            ["]F"] = { query = "@function.outer", desc = "Next function end" },
            ["]C"] = { query = "@class.outer", desc = "Next class end" },
          },
          goto_previous_start = {
            ["[f"] = { query = "@function.outer", desc = "Previous function start" },
            ["[c"] = { query = "@class.outer", desc = "Previous class start" },
          },
          goto_previous_end = {
            ["[F"] = { query = "@function.outer", desc = "Previous function end" },
            ["[C"] = { query = "@class.outer", desc = "Previous class end" },
          },
          goto_next = {
            ["]i"] = { query = "@conditional.outer", desc = "Next conditional (if statement)" },
            ["]l"] = { query = "@loop.outer", desc = "Next loop" },
          },
          goto_previous = {
            ["[i"] = { query = "@conditional.outer", desc = "Previous conditional (If statement)" },
            ["[l"] = { query = "@loop.outer", desc = "Previous loop" },
          },
        },
        swap = {
          swap_next = {
            [">a"] = { query = "@parameter.inner", desc = "Swap next argument" },
            [">f"] = { query = "@function.outer", desc = "Swap next function" },
          },
          swap_previous = {
            ["<a"] = { query = "@parameter.inner", desc = "Swap previous argument" },
            ["<f"] = { query = "@function.outer", desc = "Swap previous function" },
          },
        },
      },
    },
  },
}
