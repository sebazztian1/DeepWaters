local state = {
  title = "DeepWaters",
  menu = { "Play", "Settings", "Quit" },
  selected = 1,
  notice = "",
  windowed = { width = 0, height = 0 },
  fonts = {}
}

function love.load()
  love.graphics.setBackgroundColor(0.1, 0.12, 0.16)
  love.graphics.setDefaultFilter("nearest", "nearest")
  state.fonts.title = love.graphics.newFont(48)
  state.fonts.menu = love.graphics.newFont(22)
  state.fonts.hint = love.graphics.newFont(16)
  local w, h = love.graphics.getDimensions()
  state.windowed.width = w
  state.windowed.height = h
end

function love.update(dt) end

local function toggleFullscreen()
  local isFullscreen = love.window.getFullscreen()
  if isFullscreen then
    love.window.setFullscreen(false)
    love.window.setMode(state.windowed.width, state.windowed.height, {
      fullscreen = false,
      resizable = false,
      vsync = 1
    })
    return
  end

  local w, h = love.graphics.getDimensions()
  state.windowed.width = w
  state.windowed.height = h
  love.window.setFullscreen(true, "desktop")
end

function love.draw()
  local w, h = love.graphics.getDimensions()
  love.graphics.setFont(state.fonts.title)
  love.graphics.setColor(0.9, 0.95, 1)
  love.graphics.printf(state.title, 0, h * 0.2, w, "center")

  love.graphics.setFont(state.fonts.menu)
  local startY = h * 0.45
  local lineHeight = state.fonts.menu:getHeight() + 10
  for i, item in ipairs(state.menu) do
    local y = startY + (i - 1) * lineHeight
    if i == state.selected then
      love.graphics.setColor(1, 0.85, 0.3)
      love.graphics.printf("> " .. item, 0, y, w, "center")
    else
      love.graphics.setColor(0.9, 0.9, 0.9)
      love.graphics.printf(item, 0, y, w, "center")
    end
  end

  love.graphics.setFont(state.fonts.hint)
  love.graphics.setColor(0.7, 0.75, 0.8)
  love.graphics.printf("Enter to select | F11 fullscreen | Esc quit", 0, h - 40, w, "center")

  if state.notice ~= "" then
    love.graphics.setColor(0.75, 0.8, 0.85)
    love.graphics.printf(state.notice, 0, h - 70, w, "center")
  end
end

function love.keypressed(key)
  if key == "up" or key == "w" then
    state.selected = state.selected - 1
    if state.selected < 1 then
      state.selected = #state.menu
    end
    return
  end

  if key == "down" or key == "s" then
    state.selected = state.selected + 1
    if state.selected > #state.menu then
      state.selected = 1
    end
    return
  end

  if key == "return" or key == "kpenter" then
    local choice = state.menu[state.selected]
    if choice == "Quit" then
      love.event.quit()
      return
    end
    state.notice = choice .. " belum tersedia"
    return
  end

  if key == "f11" then
    toggleFullscreen()
    return
  end

  if key == "escape" then
    love.event.quit()
  end
end
