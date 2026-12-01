-- Rex config migrated from tmux, Ghostty and iTerm2.

-- tmux (~/.tmux.conf), prefix ctrl+b
rex.bind("ctrl+b>ctrl+a", "pane.send_key", { key = "ctrl+b" })
rex.bind("ctrl+b>r", "client.config.reload")
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+b>shift+h", "pane.resize", { amount = 2, direction = "left" })
rex.bind("ctrl+b>shift+j", "pane.resize", { amount = 2, direction = "down" })
rex.bind("ctrl+b>shift+k", "pane.resize", { amount = 2, direction = "up" })
rex.bind("ctrl+b>shift+l", "pane.resize", { amount = 2, direction = "right" })
rex.bind("ctrl+b>shift+.", "pane.move", { direction = "down" })
rex.bind("ctrl+b>shift+,", "pane.move", { direction = "up" })
rex.bind("ctrl+b>shift+=", "pane.zoom")
rex.bind("ctrl+b>ctrl+c", "session.new")
rex.bind("ctrl+b>ctrl+h", "client.tab.previous")
rex.bind("ctrl+b>ctrl+l", "client.tab.next")

-- tmux repeatable (bind -r) bindings: ctrl+b then ctrl+r enters, enter/escape leaves
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 2, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 2, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 2, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 2, direction = "right" })
rex.bind("repeat/ctrl+h", "client.tab.previous")
rex.bind("repeat/ctrl+l", "client.tab.next")

-- iTerm2 (profile "Default" key map, and GlobalKeyMap)
rex.bind("delete", "pane.send_key", { key = "ctrl+d" })
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
rex.bind("shift+cmd+left", "client.tab.move", { direction = "backward" })
rex.bind("shift+cmd+right", "client.tab.move", { direction = "forward" })

-- vim-tmux-navigator style: ctrl+h/j/k/l move between panes without the prefix.
-- When the pane runs vim/nvim/fzf (same match as the tmux plugin), the key goes to that program instead.
local nav_terminal = "com.superlogical.terminal"
local function nav_passthrough(block_id)
  local p = rex.block.call(nav_terminal, "process", { block_id = block_id })
  local name = p and p.foreground and (p.foreground.argv0 or p.foreground.name) or ""
  name = name:gsub("^.*/", ""):gsub("^-", "")
  return name:match("^g?view$") or name:match("^l?n?vim?x?$") or name:match("^fzf$")
end
for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("ctrl+" .. key, function(ctx, ev)
    if ctx.block_id and nav_passthrough(ctx.block_id) then return false end
    rex.session.focus_direction{ direction = dir }
    return true
  end)
end

-- tmux prefix keys the migration missed
rex.bind("ctrl+b>enter", "pane.copy_mode.enter")   -- bind Enter copy-mode
rex.bind("ctrl+b>ctrl+f", "session.switch")        -- bind C-f find-session
rex.bind("ctrl+b>o", "session.switch")             -- sessionx on prefix o
-- bind e: edit the config in nvim in a new tab (tmux opened ~/.tmux.conf)
rex.bind("ctrl+b>e", function(ctx, ev)
  rex.session.new_window{
    window_label = "init.lua",
    layout = rex.layout.block{
      flavor = "com.superlogical.terminal.shell",
      options = { command = { "nvim", os.getenv("HOME") .. "/.config/rex/init.lua" } },
    },
  }
  return true
end)

-- tmux built-in prefix keys (tmux defaults, so they were never in ~/.tmux.conf)
rex.bind("ctrl+b>c", "client.tab.new")                       -- new-window
rex.bind("ctrl+b>,", "client.tab.rename")                    -- rename-window
for i = 1, 9 do                                              -- select-window (base-index 1)
  rex.bind("ctrl+b>" .. i, "client.tab.goto", { index = i })
end
rex.bind("ctrl+b>n", "client.tab.next")                      -- next-window
rex.bind("ctrl+b>p", "client.tab.previous")                  -- previous-window
rex.bind("ctrl+b>shift+7", "client.tab.close")               -- & kill-window
rex.bind("ctrl+b>x", "pane.close")                           -- kill-pane
rex.bind("ctrl+b>z", "pane.zoom")                            -- zoom
rex.bind("ctrl+b>shift+5", "pane.split", { direction = "right" })  -- % split
rex.bind("ctrl+b>shift+'", "pane.split", { direction = "down" })   -- " split
rex.bind("ctrl+b>[", "pane.copy_mode.enter")                 -- copy-mode
rex.bind("ctrl+b>]", "pane.paste")                           -- paste-buffer
rex.bind("ctrl+b>s", "session.switch")                       -- choose session
rex.bind("ctrl+b>w", "session.switch")                       -- choose-tree
rex.bind("ctrl+b>shift+4", "session.rename")                 -- $ rename-session
rex.bind("ctrl+b>shift+1", "pane.move_to_new_tab")           -- ! break-pane
rex.bind("ctrl+b>;", "pane.focus_previous")                  -- last-pane
rex.bind("ctrl+b>shift+[", "pane.move", { direction = "up" })    -- { swap-pane -U
rex.bind("ctrl+b>shift+]", "pane.move", { direction = "down" })  -- } swap-pane -D
for key, dir in pairs({ left = "left", down = "down", up = "up", right = "right" }) do
  rex.bind("ctrl+b>" .. key, "pane.focus", { direction = dir })  -- arrow select-pane
end

-- tmux prefix2: ctrl+a is a second prefix with the same keys as ctrl+b (must stay last)
for _, b in ipairs(rex.bindings()) do
  if not b.mode and b.key:find("ctrl+b>", 1, true) == 1 then
    local key = "ctrl+a>" .. b.key:sub(8)
    if key == "ctrl+a>ctrl+a" then
      rex.bind(key, "pane.send_key", { key = "ctrl+a" })  -- bind C-a send-prefix -2
    elseif b.fn then
      rex.bind(key, b.fn)
    else
      rex.bind(key, b.action, b.args)
    end
  end
end
