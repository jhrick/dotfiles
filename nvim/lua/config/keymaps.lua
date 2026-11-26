local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Increment/Decrement
keymap("n", "+", "<C-a>")
keymap("n", "-", "<C-x>")

-- Delete a word backwards
keymap("n", "dw", "vb_d")

-- New tab
keymap("n", "te", "tabedit", opts)

-- Split Window
keymap("n", "ss", ":split<Return>", opts)
keymap("n", "sv", ":vsplit<Return>", opts)

-- Move between Windows
keymap("n", "sh", "<C-w>h", opts)
keymap("n", "sk", "<C-w>k", opts)
keymap("n", "sl", "<C-w>l", opts)
keymap("n", "sj", "<C-w>j", opts)

-- Comment
keymap("n", ";c", "gcc", {
  remap = true,
  desc = "Comment Line",
})

-- Go to Definition
keymap("n", ";d", vim.lsp.buf.definition, {
  desc = "Go to Definition",
})

-- Rename Symbol
keymap("n", "sr", vim.lsp.buf.rename, {
  desc = "Rename Symbol",
})

-- Code Action
keymap({ "n", "x" }, ";a", vim.lsp.buf.code_action, {
  desc = "Code Action",
})
