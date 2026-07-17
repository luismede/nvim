local keymap = vim.keymap.set
local Terminal = require("toggleterm.terminal").Terminal

local opts = { silent = true }

keymap("n", "<leader>tt", "<Plug>PlenaryTestFile", { desc = "Toggle Plenary Test" })
keymap("n", "<leader>tN", "<cmd>Netherite<CR>", { desc = "Toggle new note" })

-- Navigate buffers
keymap("n", "<S-l>", "<cmd>bnext<CR>", opts)
keymap("n", "<S-h>", "<cmd>bprevious<CR>", opts)

-- Create agent toggle float
local function toggle_agent(cmd, count, lhs)
  local terminal = Terminal:new {
    cmd = cmd,
    direction = "float",
    hidden = true,
    count = count,
    on_open = function(term)
      vim.keymap.set("t", lhs, function() term:toggle() end, { buffer = term.bufnr })
    end,
  }

  return function() terminal:toggle() end
end

local toggle_copilot = toggle_agent("copilot", 98, "<leader>tc")

-- Toggle agents CLI
keymap("n", "<leader>tc", toggle_copilot, { desc = "Open copilot" })
