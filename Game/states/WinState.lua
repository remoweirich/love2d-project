local State = require "states/State"

local WinState = { overlay = false}

local options = { "Restart", "Quit" }
local index = 1

local titleFont, menuFont, lastScale

local function ensureFonts(scale)
    if scale == lastScale then return end
    lastScale = scale
    local path = "libraries/fonts/PressStart2P-Regular.ttf"
    titleFont = love.graphics.newFont(path, math.floor(56 * scale))
    menuFont = love.graphics.newFont(path, math.floor(18*scale))
end

function WinState.enter()
    index = 1
end

function WinState.keypressed(key)
    if key == "s" or key == "down" then
        index = (index % #options) + 1
    elseif key == "w" or key == "up" then
        index = ((index - 2) % #options) + 1
    elseif key == "e" or key == "return" then
        if options[index] == "Restart" then
            WinState.onRestart()
        else
            love.event.quit()
        end
    end
end

function WinState.quit()
    love.stop()
end

function WinState.draw()
    local w, h = love.graphics.getWidth(), love.graphics.getHeight()
    local scale = h/450
    ensureFonts(scale)

    love.graphics.setColor(0, 0, 0, 1)
    love.graphics.rectangle("fill", 0, 0, w, h)

    love.graphics.setFont(titleFont)
    love.graphics.setColor(0.3, 0.95, 0.05, 1)
    love.graphics.printf("YOU WON!", 0, h * 0.25, w, "center")

    love.graphics.setFont(menuFont)
    for i, opt in ipairs(options) do
        local selected = (i == index)
        love.graphics.setColor(1, 1, 1, selected and 1 or 0.5)
        love.graphics.printf((selected and "> " or "  ") .. opt, 0, h * 0.6 + (i - 1) * 40 * scale, w, "center")
    end
    love.graphics.setColor(1, 1, 1, 1)
end

return WinState