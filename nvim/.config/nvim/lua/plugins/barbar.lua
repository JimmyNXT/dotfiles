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
        clickable = true,
    },
    config = function(_, opts)
        require('barbar').setup(opts)

        -- Ghostty intermittently drops/delays mouse events over tmux's mouse
        -- protocol (ghostty-org/ghostty#11319), which desyncs barbar's
        -- drag-start tracking and makes a plain click reorder buffers as if
        -- dragged. `move_buffer` is only ever called by that drag handler (and
        -- by the unused `:BufferMove*` commands), so neutering it keeps
        -- click-to-switch/click-to-close working while killing the reorder bug.
        require('barbar.api').move_buffer = function() end

        vim.keymap.set('n', '<Tab>', '<cmd>BufferNext<CR>', { desc = 'Move to next buffer' })
        vim.keymap.set('n', '<S-Tab>', '<cmd>BufferPrevious<CR>', { desc = 'Move to previous buffer' })
        vim.keymap.set('n', '<leader>x', '<cmd>BufferClose<CR>', { desc = 'Close current buffer' })
    end,
}
