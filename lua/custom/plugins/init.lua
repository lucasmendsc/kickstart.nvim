-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  {
    'MagicDuck/grug-far.nvim',
    cmd = 'GrugFar',
    keys = {
      {
        '<leader>sR',
        function()
          require('grug-far').open()
        end,
        mode = { 'n', 'x' },
        desc = '[S]earch and [R]eplace in project',
      },
      {
        '<leader>sb',
        function()
          require('grug-far').open {
            prefills = { paths = vim.fn.expand '%' },
          }
        end,
        mode = 'n',
        desc = '[S]earch and replace in current [B]uffer',
      },
      {
        '<leader>si',
        function()
          require('grug-far').open { visualSelectionUsage = 'auto-detect' }
        end,
        mode = { 'n', 'x' },
        desc = '[S]earch with selection or within range',
      },
    },
    opts = {},
  },
}
