local State = require "states/State"
local DialogState = require "states/DialogState"
local BookState = require "states/BookState"

local BlacksmithUI = require "UI/BlacksmithUI"

local BlacksmithState = { overlay = true }

function BlacksmithState.enter(blacksmith)
    BlacksmithState.blacksmith = blacksmith
    BlacksmithUI.toggle(BlacksmithState.blacksmith)
end

function BlacksmithState.keypressed(key)
    local blacksmith = BlacksmithState.blacksmith
    if key == "e" and not BlacksmithUI.hasPopup() then
        BlacksmithUI.toggle(blacksmith)
        State.pop()
        blacksmith.dialog.outro(blacksmith)
        DialogManager:pop()
        State.push(DialogState)
        return
    else
        BlacksmithUI.keypressed(key, blacksmith, player)
    end
end


function BlacksmithState.draw()
    BlacksmithUI.draw(player, BlacksmithState.blacksmith)
end

return BlacksmithState