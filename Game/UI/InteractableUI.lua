local ShopUI = require "UI/ShopUI"
local ChestUI = require "UI/ChestUI"
local BlacksmithUI = require "UI/BlacksmithUI"

local InteractableUI = {}


function InteractableUI.isOpen(interactable)
    if interactable then
        if interactable.type == "Player" then
            if interactable.subType == "Blacksmith" then
                return BlacksmithUI.isOpen(interactable)
            else
                return ShopUI.isOpen(interactable)
            end
        elseif interactable.type == "Chest" then
            return ChestUI.isOpen(interactable)
        end
    end
end

function InteractableUI.toggle(interactable)
    if interactable.type == "Player" then
        if interactable.subType == "Blacksmith" then
            return BlacksmithUI.toggle(interactable)
        else
            return ShopUI.toggle(interactable)
        end
    elseif interactable.type == "Chest" then
        ChestUI.toggle(interactable)
    end
end

function InteractableUI.hasPopup(interactable)
    if interactable.type == "Player" then
        if interactable.subType == "Blacksmith" then
            return BlacksmithUI.hasPopup()
        else
            return ShopUI.hasPopup()
        end
    elseif interactable.type == "Chest" then
        return ChestUI.hasPopup()
    end
end

function InteractableUI.keypressed(key, interactable, person)
    if interactable.type == "Player" then
        if interactable.subType == "Blacksmith" then
            BlacksmithUI.keypressed(key, interactable, person)
        else
            ShopUI.keypressed(key, interactable, person)
        end
    elseif interactable.type == "Chest" then
        ChestUI.keypressed(key, interactable, person)

    end
end


return InteractableUI