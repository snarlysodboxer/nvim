-- vim-gnupg: transparent GPG decrypt on open, re-encrypt on write
-- Handles *.gpg, *.pgp, *.asc; new files encrypt on first :w
-- Disables swap/undofile/shada for those buffers so plaintext stays off disk

return {
  {
    "jamessan/vim-gnupg",
    -- Must register its BufReadCmd autocmds before `nvim file.gpg` reads the file
    lazy = false,
    init = function()
      -- Encrypt new files to this key without prompting for recipients
      vim.g.GPGDefaultRecipients = { "0x7918734967A964F3" }
      -- ASCII armor for new files: text blobs in git instead of binary
      vim.g.GPGPreferArmor = 1
      -- Pipe through gpg instead of writing temp files
      vim.g.GPGUsePipes = 1
    end,
  },
}
