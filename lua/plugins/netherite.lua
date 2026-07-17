return {
  "luismede/netherite.nvim",
  config = function()
    require("netherite").setup {
      vault_path = "~/obsidian/",
      open_mode = "float",
      filename_config = {
        filename = "untitled",
        date = "%Y-%m-%d",
        time = "",
      },
    }
  end,
}
