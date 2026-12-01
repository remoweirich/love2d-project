local CommonUI = {}

CommonUI.icons = {
    { name = "Knight's Straight Sword", iconPath = "images/icons/KnightsStraightSword.png" },
    { name = "Great Health Potion", iconPath = "images/icons/GreatHealthPotion.png"},
    { name = "Executioner's Axe", iconPath = "images/icons/ExecutionersAxe.png"},
    { name = "Charon's Kiss", iconPath = "images/icons/CharonsKiss.png"},
    { name = "Unsharp Dagger", iconPath = "images/icons/UnsharpDagger.png" },
    { name = "Dirty Gold Coin", iconPath = "images/icons/Coin.png" },
    { name = "Brittle-Bone Brew", iconPath = "images/icons/BrittleBoneBrew.png" },
    { name = "Definitely Real Looking Eye", iconPath = "images/icons/DefinitelyRealLookingEye.png" }

}

CommonUI.fonts = {}
local lastScale = nil

function CommonUI.load()
    for i, icnPath in ipairs(CommonUI.icons) do
        icnPath.icon = love.graphics.newImage(icnPath.iconPath)
    end
end

function CommonUI.updateFonts(scale, baseFontSize)
    if scale == lastScale then return end
    lastScale = scale
    for name, size in pairs(baseFontSize) do
        local f = love.graphics.newFont(math.max(8, math.floor(size * scale + 0.5)))
        f:setFilter("linear", "linear")
        CommonUI.fonts[name] = f
    end
end

function CommonUI.getTransform(img)
    local winW, winH = love.graphics.getWidth(), love.graphics.getHeight()
    local imgW, imgH = img:getWidth(), img:getHeight()

    local scale = (winH * 0.85) / imgH
    local bgX = math.floor((winW - imgW * scale) / 2)
    local bgY = math.floor((winH - imgH * scale) / 2)
    local w, h = imgW * scale, imgH * scale

    return bgX, bgY, scale, w, h
end

return CommonUI