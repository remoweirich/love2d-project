local State = require "states/State"

local LoseState = { overlay = false}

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

function LoseState.enter()
    index = 1
end

function LoseState.keypressed(key)
    if key == "s" or key == "down" then
        index = (index % #options) + 1
    elseif key == "w" or key == "up" then
        index = ((index - 2) % #options) + 1
    elseif key == "e" or key == "return" then
        if options[index] == "Restart" then
            LoseState.onRestart()
        else
            love.event.quit()
        end
    end
end

function LoseState.quit()
    love.stop()
end

function LoseState.draw()
    local w, h = love.graphics.getWidth(), love.graphics.getHeight()
    local scale = h/450
    ensureFonts(scale)

    love.graphics.setColor(0, 0, 0, 1)
    love.graphics.rectangle("fill", 0, 0, w, h)

    love.graphics.setFont(titleFont)
    love.graphics.setColor(0.7, 0.05, 0.05, 1)
    love.graphics.printf("YOU DIED", 0, h * 0.25, w, "center")

    love.graphics.setFont(menuFont)
    for i, opt in ipairs(options) do
        local selected = (i == index)
        love.graphics.setColor(1, 1, 1, selected and 1 or 0.5)
        love.graphics.printf((selected and "> " or "  ") .. opt, 0, h * 0.6 + (i - 1) * 40 * scale, w, "center")
    end
    love.graphics.setColor(1, 1, 1, 1)
end

return LoseState