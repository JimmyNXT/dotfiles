return {
    'romgrk/barbar.nvim',
    dependencies = {
        'lewis6991/gitsigns.nvim',
        'nvim-tree/nvim-web-devicons',
    },
    init = function()
        vim.g.barbar_auto_setup = false
    end,
    opts = {
        sidebar_filetypes = {
            ['neo-tree'] = true, -- { event = 'BufWipeout' },
        },
        maximum_length = 30,
        -- Clicking a tab is disabled: Ghostty intermittently drops/delays mouse
        -- events over tmux's mouse protocol (ghostty-org/ghostty#11319), which
        -- desyncs barbar's drag-start tracking and makes a plain click reorder
        -- buffers as if dragged. Use the keymaps below instead.
        clickable = false,
    },
    config = function(_, opts)
        require('barbar').setup(opts)
        vim.keymap.set('n', '<Tab>', '<cmd>BufferNext<CR>', { desc = 'Move to next buffer' })
        vim.keymap.set('n', '<S-Tab>', '<cmd>BufferPrevious<CR>', { desc = 'Move to previous buffer' })
        vim.keymap.set('n', '<leader>x', '<cmd>BufferClose<CR>', { desc = 'Close current buffer' })
    end,
}
