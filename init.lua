-- 内蔵ディスプレイとサブディスプレイのウィンドウを入れ替える
-- Hammerspoon用。ホットキー: Ctrl+Option+Cmd+T

local function swapWindows()
  local screens = hs.screen.allScreens()
  if #screens < 2 then
    hs.alert.show("ディスプレイが2つありません")
    return
  end

  local primary = hs.screen.primaryScreen()
  local secondary = nil
  for _, s in ipairs(screens) do
    if s:id() ~= primary:id() then
      secondary = s
      break
    end
  end
  if not secondary then return end

  local wins = hs.window.visibleWindows()
  local moves = {}

  for _, win in ipairs(wins) do
    if win:isStandard() and not win:isFullScreen() then
      local frame = win:frame()
      local screen = win:screen()
      if screen then
        local target = (screen:id() == primary:id()) and secondary or primary
        local src = screen:frame()
        local dst = target:frame()
        -- 相対位置と相対サイズを保って移動
        local relX = (frame.x - src.x) / src.w
        local relY = (frame.y - src.y) / src.h
        local relW = frame.w / src.w
        local relH = frame.h / src.h
        table.insert(moves, {
          win = win,
          frame = {
            x = dst.x + relX * dst.w,
            y = dst.y + relY * dst.h,
            w = relW * dst.w,
            h = relH * dst.h,
          }
        })
      end
    end
  end

  for _, m in ipairs(moves) do
    m.win:setFrame(m.frame, 0)
  end

  hs.alert.show("ディスプレイを入れ替えました")
end

hs.hotkey.bind({"ctrl", "alt", "cmd"}, "T", swapWindows)
hs.alert.show("Display Toggle 読み込み完了")
