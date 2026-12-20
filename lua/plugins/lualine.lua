-- return {
-- 	{
-- 		"nvim-lualine/lualine.nvim",
-- 		config = true
-- 	}
-- }
return {
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      local colors = {
        blue   = "#81A1C1",
        cyan   = "#88C0D0",
        black  = "#2E3440",
        white  = "#D8DEE9",
        red    = "#BF616A",
        green  = "#A3BE8C",
        grey   = "#3B4252",
      }

      local bubbles_theme = {
        normal = {
          a = { fg = colors.black, bg = colors.blue },
          b = { fg = colors.white, bg = colors.grey },
          c = { fg = colors.white },
        },

        insert = { a = { fg = colors.black, bg = colors.green } },
        visual = { a = { fg = colors.black, bg = colors.cyan } },
        replace = { a = { fg = colors.black, bg = colors.red } },

        inactive = {
          a = { fg = colors.white, bg = colors.black },
          b = { fg = colors.white, bg = colors.black },
          c = { fg = colors.white },
        },
      }

      require("lualine").setup({
        options = {
          theme = bubbles_theme,
          component_separators = "",
          section_separators = { left = "", right = "" },
          globalstatus = true,
        },
        sections = {
          lualine_a = {
            { "mode", separator = { left = "" }, right_padding = 2 },
          },
          lualine_b = { "filename", "branch" },
          lualine_c = { "%=" },
          lualine_x = { "diagnostics" },
          lualine_y = { "filetype", "progress" },
          lualine_z = {
            { "location", separator = { right = "" }, left_padding = 2 },
          },
        },
      })

      -- убираем фон если хочешь “висящий” вид
      vim.cmd("highlight StatusLine guibg=none")
      vim.cmd("highlight StatusLineNC guibg=none")
    end,
  },
}
