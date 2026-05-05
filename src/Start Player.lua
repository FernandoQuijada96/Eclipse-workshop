colors = {"White", "Yellow", "Red", "Green", "Blue", "Purple"}
colorsTranslated = {"Blanco", "Amarillo", "Rojo", "Verde", "Azul", "Morado"}

wasteBag = getObjectFromGUID("8b0d5e")

function onLoad()
    self.addContextMenuItem("Pasar primer", onFirstPassPlayer)
	lockIfUnlocked()
end

function onFirstPassPlayer(player_color)
	local RoundMarker =  getObjectFromGUID("7ad23d")
    local round = tonumber(RoundMarker.getDescription())
    local player = Player[player_color]
    local playerName = player and player.steam_name or player_color
    print("¡" .. playerName .." ha pasado primero! Ronda " .. round)    
	Global.call("moveStartPlayerCard", { color = player_color})
	Global.call("saveAllMarblesToBag")
	Global.setVar("nextRoundStartPlayer", player_color)
	
	local leftColorIndex = getLeftColor(player_color)
	local rightColorIndex = getRightColor(player_color)
	
	self.clearContextMenu()
	local leftPlayer = Player[colors[leftColorIndex]] and Player[colors[leftColorIndex]].steam_name or  colorsTranslated[leftColorIndex]
	local rightPlayer = Player[colors[rightColorIndex]] and Player[colors[rightColorIndex]].steam_name or  colorsTranslated[rightColorIndex]

	self.addContextMenuItem("Sentido " .. leftPlayer, function(pc) onSetMarbleLeft(colors[leftColorIndex], colors[rightColorIndex], playerName, leftPlayer, rightPlayer) end)
	self.addContextMenuItem("Sentido " .. rightPlayer, function(pc) onSetMarbleRight(colors[rightColorIndex], colors[leftColorIndex], playerName, leftPlayer, rightPlayer) end)
	self.addContextMenuItem("Devolver carta", function(pc) returnStartPlayerCard({ saveMarbles = true }) end)
end

function returnStartPlayerCard(params)
    local saveMarbles = params and params.saveMarbles or false

    Global.call("returnStartPlayerCard")
    self.clearContextMenu()
    self.addContextMenuItem("Pasar primer", onFirstPassPlayer)

	print(saveMarbles)
    if saveMarbles then
        Global.call("saveAllMarblesToBag")
    end
end

function onSetMarbleLeft(color, rightColor, playerName, leftPlayer, rightPlayer)
	print("Se ha elegido sentido ".. leftPlayer)
	local direction = calculateDirection({color = color, isLeftDirection = true})
	Global.call("moveMarble", { color = color, direction = direction})
	Global.setVar("isReverse", false)
	self.clearContextMenu()
	self.addContextMenuItem("Cambiar sentido", function(pc) onSetMarbleRight(rightColor, color, playerName, leftPlayer, rightPlayer) end)
	self.addContextMenuItem("Devolver carta", function(pc) returnStartPlayerCard({ saveMarbles = true }) end)
end

function onSetMarbleRight(color, leftColor, playerName, leftPlayer, rightPlayer)
	print("Se ha elegido sentido ".. rightPlayer)
	local direction = calculateDirection({color = color, isLeftDirection = false})
	Global.call("moveMarble", { color = color, direction = direction})
	Global.setVar("isReverse", true)
	self.clearContextMenu()
	self.addContextMenuItem("Cambiar sentido", function(pc) onSetMarbleLeft(leftColor, color, playerName, leftPlayer, rightPlayer) end)
	self.addContextMenuItem("Devolver carta", function(pc) returnStartPlayerCard({ saveMarbles = true }) end)
end

function calculateDirection(params)
	local direction
	
	if params.isLeftDirection then 
		if params.color == "Yellow" or params.color == "Red" or params.color == "Blue" or params.color == "Purple" then 
			direction = "Left"
		else 
			direction = "Top"
		end
	else 
		if params.color == "White" or params.color == "Yellow" or params.color == "Green" or params.color == "Blue" then
			direction = "Right"
		else 
			direction = "Top"
		end
	end
	
	return direction
end

function getRightColor(color)
    for i, c in ipairs(colors) do
        if c == color then
            local leftIndex = i - 1
            if leftIndex < 1 then
                leftIndex = #colors
            end
            return leftIndex
        end
    end
    return nil
end


function getLeftColor(color)
    for i, c in ipairs(colors) do
        if c == color then
            local rightIndex = i + 1
            if rightIndex > #colors then
                rightIndex = 1
            end
            return rightIndex
        end
    end
    return nil
end

function lockIfUnlocked() 
    if not self.getLock() then
        self.setLock(true)
    end
end