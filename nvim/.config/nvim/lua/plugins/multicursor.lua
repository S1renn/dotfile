return {
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    config = function()
      local mc = require("multicursor-nvim")
      mc.setup()

      local set = vim.keymap.set

      -- 往上/下加一个光标
      set({ "n", "x" }, "<leader>k", function()
        mc.lineAddCursor(-1)
      end)

      set({ "n", "x" }, "<leader>j", function()
        mc.lineAddCursor(1)
      end)

      -- 选中下一个相同单词
      set({ "n", "x" }, "<C-n>", function()
        mc.matchAddCursor(1)
      end)

      -- Esc 清除多光标
      mc.addKeymapLayer(function(layerSet)
        layerSet("n", "<Esc>", function()
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          else
            mc.clearCursors()
          end
        end)
      end)
    end,
  },
}
