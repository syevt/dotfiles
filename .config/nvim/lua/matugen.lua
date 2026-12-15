 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#131316',
    base01 = '#1f1f22',
    base02 = '#2a2a2c',
    base03 = '#909099',
    base04 = '#c7c5cf',
    base05 = '#e4e1e5',
    base06 = '#e4e1e5',
    base07 = '#e4e1e5',
    base08 = '#ffb4ab',
    base09 = '#e9b8d9',
    base0A = '#c4c5d8',
    base0B = '#bec4ef',
    base0C = '#e9b8d9',
    base0D = '#bec4ef',
    base0E = '#c4c5d8',
    base0F = '#e1e1f5',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e4e1e5',          bg = '#131316' })
  hi('TelescopeBorder',         { fg = '#909099',             bg = '#131316' })
  hi('TelescopePromptNormal',   { fg = '#e4e1e5',          bg = '#131316' })
  hi('TelescopePromptBorder',   { fg = '#909099',             bg = '#131316' })
  hi('TelescopePromptPrefix',   { fg = '#bec4ef',             bg = '#131316' })
  hi('TelescopePromptCounter',  { fg = '#c7c5cf',  bg = '#131316' })
  hi('TelescopePromptTitle',    { fg = '#131316',             bg = '#bec4ef' })
  hi('TelescopePreviewTitle',   { fg = '#131316',             bg = '#c4c5d8' })
  hi('TelescopeResultsTitle',   { fg = '#131316',             bg = '#e9b8d9' })
  hi('TelescopeSelection',      { fg = '#e4e1e5',          bg = '#2a2a2c' })
  hi('TelescopeSelectionCaret', { fg = '#bec4ef',             bg = '#2a2a2c' })
  hi('TelescopeMatching',       { fg = '#bec4ef',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e4e1e5',          bg = '#131316' })
  hi('MiniPickBorder',         { fg = '#909099',             bg = '#131316' })
  hi('MiniPickPrompt',   { fg = '#e4e1e5',          bg = '#131316' })
  hi('MiniPickPromptPrefix',   { fg = '#bec4ef',             bg = '#131316' })
  hi('MiniPickBorderText',    { fg = '#131316',             bg = '#bec4ef' })
  hi('MiniPickMatchCurrent',      { fg = '#e4e1e5',          bg = '#2a2a2c' })
  hi('MiniPickPromptCaret', { fg = '#bec4ef',             bg = '#2a2a2c' })
  hi('MiniPickMatchRanges',       { fg = '#bec4ef',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
