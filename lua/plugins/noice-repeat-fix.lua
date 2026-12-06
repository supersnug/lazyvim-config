return {
  {
    "folke/noice.nvim",
    opts = function()
      local state = require("noice.ui.state")
      if not state._local_msg_show_workaround then
        local original_skip = state.skip
        ---@diagnostic disable-next-line: duplicate-set-field
        state.skip = function(event, ...)
          if event == "msg_show" then
            return false
          end
          return original_skip(event, ...)
        end
        state._local_msg_show_workaround = true
      end
    end,
  },
}
