return {
  "craftzdog/solarized-osaka.nvim",
  lazy = true,
  priority = 1000,
  opts = function()
    return {
      transparent = true,
    }
  end,
  config = function(_, opts)
    require("solarized-osaka").setup(opts)
    vim.cmd("colorscheme solarized-osaka")

    -- Force all panels transparent
    local highlights = {
      "Normal",
      "NormalNC",
      "NormalFloat",
      "NeoTreeNormal",
      "NeoTreeNormalNC",
      "NeoTreeEndOfBuffer",
      "NeoTreeWinSeparator",
      "ToggleTerm",
      "ToggleTermNormal",
      "Terminal",
      "SignColumn",
      "StatusLine",
      "TabLine",
      "TabLineFill",
      "WinBar",
      "WinBarNC",
    }

    for _, hl in ipairs(highlights) do
      vim.api.nvim_set_hl(0, hl, { bg = "NONE" })
    end
  end,
}
