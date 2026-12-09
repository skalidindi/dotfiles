-- tmux
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+space>r", "client.config.reload")
rex.bind("ctrl+space>ctrl+c", "session.new")
rex.bind("ctrl+space>ctrl+l", "pane.send_key", { key = "ctrl+l" })
rex.bind("ctrl+space>c", "client.tab.new")
rex.bind("ctrl+space>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+space>-", "pane.split", { direction = "down" })
rex.bind("alt+shift+h", "client.tab.previous")
rex.bind("alt+shift+l", "client.tab.next")

-- Ghostty
rex.bind("cmd+s>\\", "pane.split", { direction = "right" })
rex.bind("cmd+s>-", "pane.split", { direction = "down" })
rex.bind("cmd+s>j", "pane.focus", { direction = "down" })
rex.bind("cmd+s>k", "pane.focus", { direction = "up" })
rex.bind("cmd+s>h", "pane.focus", { direction = "left" })
rex.bind("cmd+s>l", "pane.focus", { direction = "right" })
rex.bind("cmd+s>z", "pane.zoom")
rex.bind("cmd+s>e", "pane.balance")

-- Amber plugin manager (Homebrew: rawnly/amber/amber-rex)
local function find_amber()
  local candidates = {
    "/opt/homebrew/opt/amber-rex/libexec/amber.lua",
    "/usr/local/opt/amber-rex/libexec/amber.lua",
    os.getenv("HOME") .. "/.local/share/rex/amber/amber.lua",
  }
  for _, path in ipairs(candidates) do
    local file = io.open(path, "r")
    if file then
      file:close()
      return path
    end
  end
end

local amber_path = find_amber()
if amber_path then
  dofile(amber_path).setup({ plugins = {} })
else
  rex.log("warn", "amber: amber.lua not found; run `brew install rawnly/amber/amber-rex`")
end

-- Rex agent kit: Agent Wall and New Claude (pinned in home-manager/modules/files.nix)
require("agent-kit.wall"){ key = "cmd+shift+a" }
require("agent-kit.new-claude"){ key = "cmd+shift+c" }
