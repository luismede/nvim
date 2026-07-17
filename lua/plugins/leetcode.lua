---@module 'leetcode'

local keys = {
  { "<leader>leq", mode = { "n" }, "<cmd>Leet tabs<cr>" },
  { "<leader>lex", mode = { "n" }, "<cmd>Leet tabs<cr>" },
  { "<leader>lem", mode = { "n" }, "<cmd>Leet menu<cr>" },
  { "<leader>lec", mode = { "n" }, "<cmd>Leet console<cr>" },
  { "<leader>leh", mode = { "n" }, "<cmd>Leet info<cr>" },
  { "<leader>lel", mode = { "n" }, "<cmd>Leet lang<cr>" },
  { "<leader>led", mode = { "n" }, "<cmd>Leet desc<cr>" },
  { "<leader>ler", mode = { "n" }, "<cmd>Leet run<cr>" },
  { "<leader>les", mode = { "n" }, "<cmd>Leet submit<cr>" },
  { "<leader>ley", mode = { "n" }, "<cmd>Leet yank<cr>" },
  { "<leader>leo", mode = { "n" }, "<cmd>Leet open<cr>" },
}

return {
  "kawre/leetcode.nvim",
  build = ":TSUpdate html",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
    "nvim-treesitter/nvim-treesitter",
  },
  lazy = false,
  opts = {
    lang = "cpp",

    storage = {
      home = "~/leetcodes",
    },

    cn = {
      enabled = false,
    },

    picker = { provider = "snacks-picker" },

    -- plugins = {
    -- 	non_standalone = true,
    -- },

    editor = {
      fold_imports = true,
    },

    injector = { ---@type table<lc.lang, lc.inject>
      ["cpp"] = {
        imports = function() return { "#include <bits/stdc++.h>", "using namespace std;" } end,
        after = "int main() {}",
      },
    },

    cache = { update_interval = 60 * 60 * 24 },

    hooks = {
      ["enter"] = function() pcall(vim.cmd, [[silent! Copilot disable]]) end,
    },

    theme = {},

    keys = {
      toggle = { "q", "<Esc>" },
    },

    console = {
      open_on_runcode = true,
    },

    image_support = true,
  },
}
