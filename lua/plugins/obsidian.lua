return {
  "obsidian-nvim/obsidian.nvim",
  -- the obsidian vault in this default config  ~/obsidian-vault
  -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand':
  -- event = { "bufreadpre " .. vim.fn.expand "~" .. "/my-vault/**.md" },
  lazy = true,
  cmd = { "Obsidian workspace" },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "hrsh7th/nvim-cmp",
    {
      "AstroNvim/astrocore",
      opts = {
        mappings = {
          n = {
            ["gf"] = {
              function()
                if require("obsidian.api").cursor_link() then
                  return "<Cmd>Obsidian follow_link<CR>"
                else
                  return "gf"
                end
              end,
              desc = "Obsidian Follow Link",
            },
          },
        },
      },
    },
  },
  opts = {
    legacy_commands = false,
    notes_subdir = "Thoughts",
    new_notes_location = "notes_subdir",
    picker = {
      name = "snacks.picker",
    },
    workspaces = {
      {
        name = "my_notes",
        path = "~/Documents/notes/my_notes",
      },
    },

    templates = {
      folder = "Templates",
      date_format = "%Y-%m-%d-%a",
      time_format = "%H:%M",
    },

    daily_notes = {
      folder = "Journals",
    },

    attachments = {
      folder = "Media",
      img_name_func = function() return string.format("Pasted image %s", os.date "%Y%m%d%H%M%S") end,
    },

    note_id_func = function(title)
      -- To match my Obsidian config, if no title is given at all then create a new note that simulates
      -- my random note settings, otherwise, do default Zettelkasten stuff.
      -- If I give a fully qualified name "including with .md" then that will be used
      if title == nil then return tostring(os.date "%Y-%M-%d-%H%M(%S)") end
      local suffix = ""
      -- If title is given, transform it into valid file name.
      suffix = title:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()

      return tostring(os.time()) .. "-" .. suffix
    end,
  },
}
