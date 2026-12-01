local Item = {}
Item.__index = Item


function Item.new(type, name, base_weight, value, description)
    local instance = { 
        type = type, name = name, 
        base_weight = base_weight, 
        value = value, description = description
    }

    setmetatable(instance, Item)
    return instance
end

function Item:describe()
    local printString = "Weight: " .. self.base_weight .. "kg\nValue: " .. self.value .. "G\n" .. self.description
    return printString
end

function Item:displayAfterType(x, y, u, fonts)
    return nil
end

function Item:display()
    local printString = self.name
    return printString
end

function Item:sell(inv)
    print("There you go! " .. "(hands over " .. self.value .. " gold pieces)\n")
    inv:remove_item(self)

end

return Item