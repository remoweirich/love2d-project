local Dialove = require "libraries/Dialove"
local State = require "states/State"
local WinState = require "states/WinState"

local Dialog = {}

function Dialog.load()
    DialogManager = Dialove.init({
    font = love.graphics.newFont("libraries/fonts/PressStart2P-Regular.ttf", 16), -- Optional: pass your custom LÖVE font
    viewportW = love.graphics.getWidth(), -- Optional: defaults to window width (set to canvas width if using a canvas)
    viewportH = love.graphics.getHeight(), -- Optional: defaults to window height
    typingVolume = 0.1 -- Optional: 0 to 1
  })
end


function Dialog.update(dt)
    DialogManager:update(dt)
end

function Dialog.draw()
    DialogManager:draw()
end

function Dialog.isRunning()
    if DialogManager:getActiveDialog() then return true end
    for _, list in pairs(DialogManager.activeDialogListMap) do
        if #list > 0 then return true end
    end
    return false
end

Dialog.shopkeeperDialog = { 
    introNotMet = function (shop)
        if not shop.haveMet then
            DialogManager:push({
                title = "Shopkeeper " .. shop.name,
                text = "Hello there! I haven't seen you around here any time lately."
            })
            DialogManager:push({
                title = "Shopkeeper " .. shop.name,
                text = "Anyway, my name is " .. shop.name ..  ", I'm the shopkeeper around here. What's your name?",
                options = {
                    {
                        "Don't say your name",
                        function () DialogManager:show("Okay I guess...\n Well anyhow, how can i help you?") end
                    },
                    {
                        "Tell him your name",
                        function () DialogManager:show("Nice to meet you!\n How can I help you?") end
                    }
                }
            })
            shop.haveMet = true
        end
    end,
    introMet = function (shop)
        DialogManager:push({
            title = "Shopkeeper " .. shop.name,
            text = Dialog.randomHello()
        })
    end,
    outro = function (shop, bought)
        if bought then
            DialogManager:push({
                title = "Shopkeeper " .. shop.name,
                text = "Thanks for coming, be safe out there!"
            })
        else
            DialogManager:push({
                title = "Shopkeeper " .. shop.name,
                text = "Didn't buy anything? Well you know where to find me if you change your mind"
            })
        end
    end
}


Dialog.blacksmithDialog = {
    introNotMet = function(blacksmith)
        if blacksmith.haveMet == false then
            DialogManager:push({
                title = "Blacksmith " .. blacksmith.name,
                text = "Another lost soul down here eh?\n I hope you're more talkative than the other folk around here."
            })
            DialogManager:push({
                title = "Blacksmith " .. blacksmith.name,
                text = "But hey, what can I do ye for? Got any weapons that need sharpening?"
            })
            blacksmith.haveMet = true
        end
    end,

    introMet = function(blacksmith)
        DialogManager:push({
            title = "Blacksmith " .. blacksmith.name,
            text = Dialog.randomHelloBl()
        })
    end,

    outro = function(blacksmith)
        DialogManager:push({
            title = "Blacksmith " .. blacksmith.name,
            text = "Be safe out there, folk down here be making you crazy, I'm telling you!"
        })
    end

}


Dialog.startingDialog = {
    introNotMet = function(npc)
        DialogManager:push({
            title = npc.name,
            text = "Ah, you must be the one Jeffrey sent!"
        })
        DialogManager:push({
            title = npc.name,
            text = "No? Oh... You sure match his description, with your... hair.. and stuff.."
        })
        DialogManager:push({
            title = npc.name,
            text = "Well anyway, I was just now wondering how I could get into that cave a bit south from here.."
        })
        DialogManager:push({
            title = npc.name,
            text = "Someone stole something very dear to me, you know...\n But you seem strong and much more capable than I am! Would you help me out here?",
            options = {
                {
                    "Help him",
                    function ()
                        DialogManager:show("Great! Now, You're looking for something that looks like an Eye!...\nDon't be silly, it's not a real eye of course haha!\nWell, let me know, when you found it. I will reward you handsomely!")
                    end
                }
            }
        })
        npc.haveMet = true
    end,

    introMet = function (npc, found)
        if found then     
            DialogManager:push({
                title = npc.name,
                text = "Wow, you really found it! I knew I could count on you.\nWell done!",
                options = {
                    {
                        "Give him the eye",
                        function ()
                            State.push(WinState)
                        end
                    }
                }
            })
        else
            DialogManager:push({
                title = npc.name,
                text = "You really found it?.. Oh, nevermind then. I will continue believing in you!."
            })
            return false
        end
    end
}


function Dialog.randomHello()
    local texts = {
      "Hey, haven't we met before? Your face certainly looks familiar to me.\n How can I help you today?",
      "Hey buddy, how can I help you?",
      "Hi there, you wanna buy something?",
      "Nice to see you! I'm here to trade, buy or sell!",
      "Still alive huh? Maybe some stuff im selling can make staying alive easier",
      "Ahhh, I see some gold shining in your pockets, come on and spend some!",
      "Today I'm in the mood for spending some gold myself. Have you got something for me?"
    }
    return texts[love.math.random(1, #texts)]
end

function Dialog.randomHelloBl()
    local texts = {
        "Hey, haven't we met before? Your face certainly looks familiar to me.\n Can I help you with smithing?",
        "Hi, how can I help you?",
        "gurhgrhrhr...\n kiddinnggg, should've seen your face!!\n Anyway, what can I do ye for?",
        "Wow, that weapon there definitely needs some sharpening, let me help you.",
        "Give an old man some work, come on"
    }
    return texts[love.math.random(1, #texts)]
end


return Dialog