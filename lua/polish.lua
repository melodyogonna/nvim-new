-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").mojo = {
      install_info = {
        revision = "v2.1.0",
        url = "https://github.com/dmitry-salin/tree-sitter-mojo",
      },
      tier = 2,
    }
  end,
})
return function()
  local g = vim.g
  g["test#strategy"] = "neovim"
  g["go_gopls_enabled"] = 0
end
