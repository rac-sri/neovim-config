-- Standalone plugins with less than 10 lines of config go here
return {
  {
    -- Tmux & split window navigation
    'christoomey/vim-tmux-navigator',
  },
  {
    -- Detect tabstop and shiftwidth automatically
    'tpope/vim-sleuth',
  },
  {
    -- Powerful Git integration for Vim
    'tpope/vim-fugitive',
  },
  {
    -- GitHub integration for vim-fugitive
    'tpope/vim-rhubarb',
  },
  {
    -- Hints keybinds
    'folke/which-key.nvim',
  },
  {
    -- Autoclose parentheses, brackets, quotes, etc.
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = { enable_check_bracket_line = false },
    config = function(_, opts)
      local autopairs = require('nvim-autopairs')
      local Rule = require('nvim-autopairs.rule')
      local cond = require('nvim-autopairs.conds')
      autopairs.setup(opts)

      -- Pair brackets even before existing text; retain quote safeguards.
      for _, char in ipairs({ '(', '[', '{' }) do
        autopairs.get_rules(char)[1]:with_pair(function() return true end, 1)
      end

      -- Allow tags and generics, but skip spaced comparisons and operators.
      autopairs.add_rule(Rule('<', '>')
        :with_move(cond.after_text('>'))
        :with_pair(function(context)
          if context.line:sub(1, context.col - 1):match('%S%s+$') then
            return false
          end
        end)
        :with_pair(cond.not_before_text('<'))
        :with_pair(cond.not_after_text('=')))
    end,
  },
  {
    -- Highlight todo, notes, etc in comments
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },
  {
    -- High-performance color highlighter
    'norcalli/nvim-colorizer.lua',
    config = function()
      require('colorizer').setup()
    end,
  },
}
