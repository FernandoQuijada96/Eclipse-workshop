--[[ Lua code. See documentation: http://api.tabletopsimulator.com/ --]]

local playerColorOrder = {"White","Yellow","Red","Green","Blue","Purple"}

local playerTimers = {
    White = 0, Yellow = 0, Red = 0,
    Green = 0, Blue = 0, Purple = 0
}

local systemTimer = 0
local activeTimerType = nil   -- "player" or "system"
local activePlayerColor = nil
local timerStart = nil
local nextRoundStartPlayer = nil
local roundDirection = "clockwise"   -- default

discoveryTilePileGUID = "3c0b57"
ancientPileGUID = "4d2372"
wasteBagGUID = "8b0d5e"

local startPlayerCardGUID = "dd7a2e"

local ArrowGUID = "6b2eec"
  
local ValidColors = {
   White = true,
   Yellow = true,
   Red = true,
   Green = true,
   Blue = true,
   Purple = true
}

local LeftColors = {
   Green = true,
   Blue = true,
   Purple = true
}

local BoardPositions = {
   White = {44, 0, -45},
   Yellow = {0, 0, -45},
   Red = {-44, 0, -45},
   Green = {-44, 0, 45},
   Blue = {0, 0, 45},
   Purple = {44, 0, 45},
}

local StartPlayerCardPosition = {
   White = {39, 1, -32},
   Yellow = {0, 1, -34.5},
   Red = {-29, 1, -32},
   Green = {-29, 1, 32},
   Blue = {0, 1, 34.5},
   Purple = {39, 1, 32},
   Base = {30.35, 0.96, -19.79}
}

local BoardRotations = {
   White = {0, 180, 0},
   Yellow = {0, 180, 0},
   Red = {0, 180, 0},
   Green = {0, 360, 0},
   Blue = {0, 360, 0},
   Purple = {0, 360, 0},
}

local HomeSystemPositions = {
   White = {10.32, 1.2, -5.96},
   Yellow = {0, 1.2, -11.92},
   Red = {-10.32, 1.2, -5.96},
   Green = {-10.32, 1.2, 5.96},
   Blue = {0, 1.2, 11.92},
   Purple = {10.32, 1.2, 5.95},
}

local HomeSystemRotations = {
   White = {0, 120, 0},
   Yellow = {0, 180, 0},
   Red = {0, 240, 0},
   Green = {0, 300, 0},
   Blue = {0, 360, 0},
   Purple = {0, 60, 0},
}

local AmbassadorPositions = {
   White = {30.36, 0, -50},
   Yellow = {-13.54, 0, -50},
   Red = {-57.50, 0, -50},
   Green = {-30.57, 0, 50},
   Blue = {13.46, 0, 50},
   Purple = {57.64, 0, 50},
}

local FirstDiscsGUID = {
   White = "df075e",
   Yellow = "1efd51",
   Red = "73ca38",
   Green = "d2c02f",
   Blue = "191fbe",
   Purple = "351166",
}

local FirstShipGUID = {
   White = {"3495d9", "aafc06"},
   Yellow = {"3a3520", "51f887"},
   Red = {"8ae252", "bc4ce9"},
   Green = {"58f70d", "48677c"},
   Blue = {"149ac2", "330677"},
   Purple = {"030ef9", "d49f5c"},
}

local ColorTintValues = {
    White  = {1, 1, 1},
    Yellow = {1, 1, 0},
    Red    = {1, 0, 0},
    Green  = {0, 1, 0},
    Blue   = {0, 0, 1},
    Purple = {0.6, 0, 0.6},
    Black  = {0.1, 0.1, 0.1}
}

local ProductionCubesGUID = {
   White = {
      material = {"1effcb", "e7418e"},
      science = {"fb7f2c", "261b5c"},
      money = {"7fda47", "d6726e"}
   },
   Yellow = {
      material = {"4264a6", "65222f"},
      science = {"cc834c", "bf58e8"},
      money = {"3c2703", "548e89"}
   },
   Red = {
      material = {"8559a8", "fe4c1d"},
      science = {"3b401e", "a9d44e"},
      money = {"fe9257", "10a1b8"}
   },
   Green = {
      material = {"e49228", "28392e"},
      science = {"5f23fa", "57999b"},
      money = {"a06222", "d1fdd1"}
   },
   Blue = {
      material = {"6c25b5", "02b252"},
      science = {"510d20", "530341"},
      money = {"0077be", "7869a5"}
   },
   Purple = {
      material = {"1b97b0", "4a7116"},
      science = {"59902e", "5930fb"},
      money = {"f559c3", "d0b347"}
   }
}

local ResourcesGUID = {
   White = {"9fa0fc", "e91828", "82f45b"},
   Yellow = {"b9c583", "71e2f4", "b5e36b"},
   Red = {"bff14a", "f142b5", "173ef1"},
   Green = {"be52d0", "241742", "36350a"},
   Blue = {"596221", "874126", "78d03f"},
   Purple = {"d1bb91", "69f2f8", "57ef1a"},
}

local ResourceDistance = {
	[2] = 1.82,
	[3] = 2.72,
	[4] = 3.62,
	[6] = 5.42,
	[26] = 11.81
}

local MarblesGUID = {
White = "5b6304",
Yellow = "5eda4d",
Red = "3be21b", 
Green = "a9b330", 
Blue = "3f61b8", 
Purple = "27ad7a"
}

local SpecialRaces = {
   "Orion Hegemony",
}

local RoundMarker_GUID = '7ad23d'
local TechBag_GUID = 'd67d39'
local ReputationBag_GUID = '3c5d08'
local DiscoveryBag_GUID = '3c0b57'
local Sector1Bag_GUID = '2adc64'
local Sector2Bag_GUID = '3ae266'
local Sector3Bag_GUID = 'd5cb79'
local ExtraS3Bag_GUID = '69b446'
local OutpostBag_GUID = '54fe91'
local AmbassadorBag_GUID = '0d6bda'

local RoundMarker = nil
local TechBag = nil
local ReputationBag = nil
local DiscoveryBag = nil
local Sector1Bag = nil
local Sector2Bag = nil
local Sector3Bag = nil
local OutpostBag = nil
local AmbassadorBag = nil

local TableGUIDs = {'002b10','f7a579','69781d','4493a4',
                    'd38d11','63752e','cafe1f'}
local PassCards = { White = '891c67',
                    Yellow = 'a43390',
                    Red = '9ea7f0',
                    Green = '76064c',
                    Blue = 'e1fdba',
                    Purple = '614168'}
local tColor = { M = {1, 0.7, 0.8}, 
                 G = {0.7, 1, 0.7},
                 N = {1, 1, 0.7},
                 R = {0.7, 0.8, 1}}
local tBase = {  M = Vector(40.50, 1.38,  9.12),
                 G = Vector(38.68, 1.38,  9.12),
                 N = Vector(36.86, 1.38,  9.12),
                 R = Vector(40.77, 1.04, 13.76)}
local rBase = Vector(42.44, 1.5, 10.54)
local aBase = Vector(36.07, 2.5, 16.55)
local rdBase = Vector(42.5, 1.5, 10.56)
local offsetTech = -1.814
local offsetRare = -1.72
local offsetRound = -1.56
local offsetAmbassador = -2.04
local outerSectors = {2, 5, 8, 14, 16, 18}
local passed = {White = true, Yellow = true, Red = true,
                Green = true, Blue = true, Purple = true}
local passCheck = nil
local currentMarble = nil
local startPlayerColor

function startPlayerTimer(color)
    --TO DO
end
function stopActiveTimer()
    --TO DO
end

-- TO DO Use those functions
function onPlayerTurnStart(player_color)
    startPlayerTimer(player_color)
end

function onPlayerTurnEnd(player_color)
    stopActiveTimer()
end

function prunePlayerColorOrder()
    local seated = getSeatedPlayers() or {}
    local seatedSet = {}
    for _, color in ipairs(seated) do
        seatedSet[color] = true
    end

    for i = #playerColorOrder, 1, -1 do
        if not seatedSet[playerColorOrder[i]] then
            table.remove(playerColorOrder, i)
        end
    end
end

function setRoundDirection(params)
    local reverse = params and params.clockwise == false
    roundDirection = reverse and "reverse" or "clockwise"
    roundStartPlayer = params.startPlayer or roundStartPlayer
    Global.setVar("isReverse", reverse)
    Global.setVar("roundDirection", roundDirection)
    Global.setVar("roundStartPlayer", roundStartPlayer)
end

function getRoundDirection()
    local direction = Global.getVar("roundDirection") or roundDirection
    if direction ~= "reverse" then
        direction = "clockwise"
    end
    return direction
end

function getActivePlayerOrder()
    local seated = getSeatedPlayers() or {}
    local seatedSet = {}
    for _, color in ipairs(seated) do
        seatedSet[color] = true
    end

    local activeOrder = {}
    for _, color in ipairs(playerColorOrder) do
        if seatedSet[color] then
            table.insert(activeOrder, color)
        end
    end

    return activeOrder
end

function getTurnOrder(startColor)
    local order = getActivePlayerOrder()
    local reverse = getRoundDirection() == "reverse"
    local n = #order
    if n == 0 then return {} end

    local startIndex = 1
    for i, color in ipairs(order) do
        if color == startColor then
            startIndex = i
            break
        end
    end

    local result = {}
    for i = 0, n - 1 do
        local idx
        if reverse then
            idx = ((startIndex - 1 - i) % n) + 1
        else
            idx = ((startIndex - 1 + i) % n) + 1
        end
        table.insert(result, order[idx])
    end

    return result
end

function isGuidInBag(bag, guid)
    if not bag or not guid then return false end
    for _, entry in ipairs(bag.getObjects()) do
        if entry.guid == guid then
            return true
        end
    end
    return false
end

function saveArrow()
    local bag = getObjectFromGUID(wasteBagGUID)
    if not bag then
        print("Waste Bag not found: " .. tostring(wasteBagGUID))
        return
    end

    if not isGuidInBag(bag, ArrowGUID) then
       local obj = getObjectFromGUID(ArrowGUID)
       if obj then
          bag.putObject(obj)
        else
           print("Flecha no encontrada: " .. ArrowGUID)
        end 
    end
end

function setObjectColor(guid, colorName)
    local obj = getObjectFromGUID(guid)
    if not obj then
        print("Objeto no encontrado: " .. tostring(guid))
        return
    end

    local tint = ColorTintValues[colorName]
    if not tint then
        print("Color no válido: " .. tostring(colorName))
        return
    end

    obj.setColorTint(tint)
end

function calculateRotation(params)
	local arrowRotation;
	if not startPlayerColor then
		print("Arrow Error, no se ha almacenado bien el color del jugador inicial")
	end
	
	if LeftColors[startPlayerColor] then 
		if params.direction == "Top" then 
			arrowRotation = {0, 270, 0}
		elseif params.direction == "Left" then
			arrowRotation = {0, 180, 0}
		else 
			arrowRotation = {0, 0, 0}
		end
	else 
		if params.direction == "Top" then 
		    arrowRotation = {0, 90, 0}
		elseif params.direction == "Left" then
		    arrowRotation = {0, 0, 0}
		else 
		    arrowRotation = {0, 180, 0}
		end
	end

	return arrowRotation
end

function calculatePosition(params)
	local arrowDistanceFromCard = 4
	local startPlayerCardPosition = StartPlayerCardPosition[startPlayerColor]
	local arrowPosition
	if not startPlayerColor then
		print("Arrow Error, no se ha almacenado bien el color del jugador inicial")
	end
	
	if LeftColors[startPlayerColor] then 
		if params.direction == "Top" then 
			arrowPosition = {startPlayerCardPosition[1], startPlayerCardPosition[2], startPlayerCardPosition[3] - arrowDistanceFromCard}
		elseif params.direction == "Left" then
			arrowPosition = {startPlayerCardPosition[1] + arrowDistanceFromCard, startPlayerCardPosition[2], startPlayerCardPosition[3]}
		else 
			arrowPosition = {startPlayerCardPosition[1] - arrowDistanceFromCard, startPlayerCardPosition[2], startPlayerCardPosition[3]}
		end
	else 
		if params.direction == "Top" then 
			arrowPosition = {startPlayerCardPosition[1], startPlayerCardPosition[2], startPlayerCardPosition[3] + arrowDistanceFromCard}
		elseif params.direction == "Left" then
			arrowPosition = {startPlayerCardPosition[1] - arrowDistanceFromCard, startPlayerCardPosition[2], startPlayerCardPosition[3]}
		else 
			arrowPosition = {startPlayerCardPosition[1] + arrowDistanceFromCard, startPlayerCardPosition[2], startPlayerCardPosition[3]}
		end
	end

	return arrowPosition
end

function moveMarble(params)
	saveArrow()
	arrowPosition = calculatePosition({direction = params.direction})
	arrowRotation = calculateRotation({direction = params.direction})
	if not arrowPosition then 
	   print("Error al calcular posición de la canica")
	end
	
	local wasteBag = getObjectFromGUID(wasteBagGUID)

    local arrowObj = wasteBag.takeObject({
           guid = ArrowGUID,
           position = arrowPosition,
           rotation = arrowRotation,
           smooth = false
	})

    if arrowObj then
    Wait.condition(
        function()
            setObjectColor(ArrowGUID, params.color)
            arrowObj.setLock(true)
        end,
        function()
            return arrowObj.resting
        end
    )
    end
end


function moveStartPlayerCard(params)
	local startPlayerCardPosition =  StartPlayerCardPosition[params.color]
	local startPlayerCardRotation = BoardRotations[params.color]
	
	local startPlayerCard = getObjectFromGUID(startPlayerCardGUID)
	startPlayerCard.setPositionSmooth(startPlayerCardPosition, false, true)
	startPlayerCard.setRotationSmooth(startPlayerCardRotation, false, true)
	startPlayerColor = params.color
end

function returnStartPlayerCard()
	local startPlayerCardPosition =  StartPlayerCardPosition["Base"]
	local startPlayerCardRotation = {0, 270, 0}
	local startPlayerCard = getObjectFromGUID(startPlayerCardGUID)
	startPlayerCard.setPositionSmooth(startPlayerCardPosition, false, true)
	startPlayerCard.setRotationSmooth(startPlayerCardRotation, false, true)
end

function selectSpecie(params)
	local playerName = Player[params.color].steam_name
    
    if not ValidColors[params.color] then
        print("Error: " .. playerName .. " siéntate antes de elegir raza")
        return
    end

    printToAll("¡" .. playerName .. " ha elegido " .. params.race .. "!", params.color)
	
    -- Global tables by player color
    local boardPosition = BoardPositions[params.color]
    local boardRotation = BoardRotations[params.color]
    local homeSystemPosition = HomeSystemPositions[params.color]
    local homeSystemRotation = HomeSystemRotations[params.color]
    local ambassadorPosition = AmbassadorPositions[params.color]
    local firstDiscGUID = FirstDiscsGUID[params.color]
    local firstShipGUID = FirstShipGUID[params.color][params.shipType]
    local resourcesGUID = ResourcesGUID[params.color]
	
    local bagObject = getObjectFromGUID(params.bagGUID)

	-- Set extra colony ship position
	local colonyShipPosition 
	if LeftColors[params.color] then 
		colonyShipPosition = {ambassadorPosition[1] + 5.52, ambassadorPosition[2], ambassadorPosition[3]}
	else
		colonyShipPosition = {ambassadorPosition[1] - 5.52, ambassadorPosition[2], ambassadorPosition[3]}
	end
				
    -- If bag has objects draft from bag
	local board
    if bagObject ~= nil and #bagObject.getObjects() > 0 then
        board = bagObject.takeObject({
        guid = params.boardGUID,
        position = boardPosition,
        rotation = boardRotation,
        smooth = true
        })
        
        local homeSystem = bagObject.takeObject({
        guid = params.homeSystemGUID,
        position = homeSystemPosition,
        rotation = homeSystemRotation,
        smooth = false
        })

        local ambassador = bagObject.takeObject({
        guid = params.ambassadorGUID,
        position = ambassadorPosition,
        rotation = boardRotation,
        smooth = true
        })
		
		if params.extraColonyShipGUID and params.extraColonyShipGUID ~= "" then
			local extraColonyShip = bagObject.takeObject({
        	guid = params.extraColonyShipGUID,
        	position = colonyShipPosition,
        	rotation = boardRotation,
        	smooth = true
            })			
		end
    -- If bag is empty, draft from table
    else
        board = getObjectFromGUID(params.boardGUID)
        board.setPositionSmooth(boardPosition, false, true)
        board.setRotationSmooth(boardRotation, false, true)
        local homeSystem = getObjectFromGUID(params.homeSystemGUID)
        homeSystem.setPosition(homeSystemPosition)
        homeSystem.setRotation(homeSystemRotation)
        local ambassador = getObjectFromGUID(params.ambassadorGUID)
        ambassador.setPositionSmooth(ambassadorPosition, false, true)
        ambassador.setRotationSmooth(boardRotation, false, true)
		if params.extraColonyShipGUID and params.extraColonyShipGUID ~= "" then
		    local extraColonyShip = getObjectFromGUID(params.extraColonyShipGUID)
            extraColonyShip.setPositionSmooth(colonyShipPosition, false, true)
            extraColonyShip.setRotationSmooth(boardRotation, false, true)
		end
    end
	
	board.setLock(true)
	
    local firstDisc = getObjectFromGUID(firstDiscGUID)
    firstDisc.setPositionSmooth(homeSystemPosition, false, true)	
	
    local currentHomeSystemPosition = getObjectFromGUID(params.homeSystemGUID).getPosition()	
    local shipPosition
    local materialCubePosition
    local scienceCubePosition
    local moneyCubePosition
    local resourceInitPosition = getObjectFromGUID(resourcesGUID[3]).getPosition()
    local materialPosition
    local sciencePosition
    local moneyPosition 

    if LeftColors[params.color] then
        shipPosition = {currentHomeSystemPosition.x + 2, currentHomeSystemPosition.y, currentHomeSystemPosition.z + 4}
        materialPosition = {resourceInitPosition.x - ResourceDistance[params.startingResources.material], resourceInitPosition.y, resourceInitPosition.z}
        sciencePosition = {resourceInitPosition.x - ResourceDistance[params.startingResources.science], resourceInitPosition.y + 1, resourceInitPosition.z}
		-- Eridani special case
		if params.startingResources.money > 15 then 
		    moneyPosition = {resourceInitPosition.x - ResourceDistance[params.startingResources.money] , resourceInitPosition.y + 2, resourceInitPosition.z + 6.93}
		else 
            moneyPosition = {resourceInitPosition.x - ResourceDistance[params.startingResources.money] , resourceInitPosition.y + 2, resourceInitPosition.z }
		end
    else
        shipPosition = {currentHomeSystemPosition.x - 2, currentHomeSystemPosition.y, currentHomeSystemPosition.z - 4}
        materialPosition = {resourceInitPosition.x + ResourceDistance[params.startingResources.material], resourceInitPosition.y, resourceInitPosition.z}
        sciencePosition = {resourceInitPosition.x + ResourceDistance[params.startingResources.science], resourceInitPosition.y + 1 , resourceInitPosition.z}
		-- Eridani special case
		if params.startingResources.money > 15 then 
		    moneyPosition = {resourceInitPosition.x + ResourceDistance[params.startingResources.money] , resourceInitPosition.y + 2, resourceInitPosition.z - 6.93}
		else 
            moneyPosition = {resourceInitPosition.x + ResourceDistance[params.startingResources.money] , resourceInitPosition.y + 2, resourceInitPosition.z}
		end
    end
    	
    local firstShip = getObjectFromGUID(firstShipGUID)
	moveProductions({ 
	color = params.color,
	startingPosition = currentHomeSystemPosition,
	productions = params.startingPlanets
	})
	
    local material = getObjectFromGUID(resourcesGUID[1])
    local science = getObjectFromGUID(resourcesGUID[2])
    local money = getObjectFromGUID(resourcesGUID[3])
    firstShip.setPositionSmooth(shipPosition, false, true)
    material.setPositionSmooth(materialPosition, false, true)
    science.setPositionSmooth(sciencePosition, false, true)
    money.setPositionSmooth(moneyPosition, false, true)
	
end

function moveProductions(params)
    local position = { x = params.startingPosition.x, y = params.startingPosition.y, z = params.startingPosition.z }
	local xSeparation = 1
	local zSeparation = 4
	local firstXSeparation = 1.5
	local resource
    if LeftColors[params.color] then
		position.x = position.x + firstXSeparation
        position.z = position.z + zSeparation
        for i = 1, params.productions.material do
			position.x = position.x - xSeparation
			resource = getObjectFromGUID(ProductionCubesGUID[params.color].material[i])
			resource.setPositionSmooth({position.x, position.y, position.z}, false, true)
        end
		for i = 1, params.productions.science do
			position.x = position.x - xSeparation
			resource = getObjectFromGUID(ProductionCubesGUID[params.color].science[i])
			resource.setPositionSmooth({position.x, position.y, position.z}, false, true)
        end
		for i = 1, params.productions.money do
			position.x = position.x - xSeparation
			resource = getObjectFromGUID(ProductionCubesGUID[params.color].money[i])
			resource.setPositionSmooth({position.x, position.y, position.z}, false, true)
        end
    else
		position.x = position.x - firstXSeparation
        position.z = position.z - zSeparation
        for i = 1, params.productions.material do
			position.x = position.x + xSeparation
			resource = getObjectFromGUID(ProductionCubesGUID[params.color].material[i])
			resource.setPositionSmooth({position.x, position.y, position.z}, false, true)
        end
		for i = 1, params.productions.science do
			position.x = position.x + xSeparation
			resource = getObjectFromGUID(ProductionCubesGUID[params.color].science[i])
			resource.setPositionSmooth({position.x, position.y, position.z}, false, true)
        end
		for i = 1, params.productions.money do
            position.x = position.x + xSeparation
			resource = getObjectFromGUID(ProductionCubesGUID[params.color].money[i])
			resource.setPositionSmooth({position.x, position.y, position.z}, false, true)
        end
    end
end

--[[ The onLoad event is called after the game save finishes loading. --]]
function onLoad()
    RoundMarker = getObjectFromGUID(RoundMarker_GUID)
    TechBag = getObjectFromGUID(TechBag_GUID)
    ReputationBag = getObjectFromGUID(ReputationBag_GUID)
    DiscoveryBag = getObjectFromGUID(DiscoveryBag_GUID)
    Sector1Bag = getObjectFromGUID(Sector1Bag_GUID)
    Sector2Bag = getObjectFromGUID(Sector2Bag_GUID)
    Sector3Bag = getObjectFromGUID(Sector3Bag_GUID)
    ExtraS3Bag = getObjectFromGUID(ExtraS3Bag_GUID)
    OutpostBag = getObjectFromGUID(OutpostBag_GUID)
    AmbassadorBag = getObjectFromGUID(AmbassadorBag_GUID)
    for _,id in pairs(TableGUIDs) do
        -- Lock all the side tables --
        getObjectFromGUID(id).interactable = false
    end
    shuffleEverything()
end


-- Shuffle all bags and stacks --
function shuffleEverything()
    TechBag.shuffle()
    ReputationBag.shuffle()
    DiscoveryBag.shuffle()
    Sector1Bag.shuffle()
    Sector2Bag.shuffle()
    Sector3Bag.shuffle()
    OutpostBag.shuffle()
    AmbassadorBag.shuffle()
end


-- Arrange various tiles for first turn setup.
function setupTiles(players)
    local trim = Sector3Bag.getQuantity() - outerSectors[players]
    if trim > 0 then 
        Wait.time(tossOuterSectors, 0.2, trim)
    end
    local d = DiscoveryBag.takeObject({rotation = {180,-45,0}})
    d.setPositionSmooth(Vector(0, 2, 0), false, false)
    local pos = aBase
    Wait.time(function() 
            local a = AmbassadorBag.takeObject({rotation = {0,-90,0}})
            a.setPositionSmooth(pos, false, false)
            pos = pos + Vector(offsetAmbassador, 0, 0)
        end, 0.5, 4)
end


-- Main scripting function for round cleanup --
function nextRound()
    nextRoundStartPlayer = nil 
    local players = #getSeatedPlayers()
    local round = tonumber(RoundMarker.getDescription()) + 1
    local newTechs = players + 3
    if round > 8 then
        broadcastToAll("-- Game Over! --")
        return
    elseif round == 1 then
        printToAll(string.format("- Setting up for %d players -", players),
            {0.8,0.8,0.8})
        shuffleEverything()
        setupTiles(players)
        newTechs = (players * 2) + 8
    end
    TechBag.shuffle()
    Wait.time(drawTech, 0.4, newTechs)
    refreshColonyShips()
    setPassCards()
    advanceRound(round)
	local startPlayerCard = getObjectFromGUID(startPlayerCardGUID)
	startPlayerCard.call("returnStartPlayerCard", { saveMarbles = false })
end


-- Move the round token and annouce --
function advanceRound(round)
    RoundMarker.setDescription(round)
    RoundMarker.setPositionSmooth(rdBase + Vector(0,0,offsetRound*round))
    RoundMarker.setRotationSmooth({0,180,0})
    broadcastToAll(string.format("-- Round #%d --", round))
end


-- Unflip all colony ships --
function refreshColonyShips()
    for _,obj in pairs(getAllObjects()) do
        if obj.getName() == "Colony Ship" then
            if obj.is_face_down == true then
                obj.flip()
            end
        end
    end
end


-- Watch and mark pass cards --
function setPassCards()
    if passCheck ~= nil then Wait.stop(passCheck) end
    for color,guid in pairs(PassCards) do
        passed[color] = false
        local obj = getObjectFromGUID(guid)
        obj.setName("Actions")
        obj.setLock(false)
        if obj.is_face_down == true then
            obj.flip()
        end
    end
    Wait.time(setPassCheck, 4)
end

function setPassCheck()
    passCheck = Wait.condition(
        function() printToAll("- All Players Passed -", {0.8,0.8,0.8}) end,
        handlePassCards)
end

function handlePassCards()
    local allPlayersPassed = true
    for _,color in pairs(getSeatedPlayers()) do
        if passed[color] == false then
            allPlayersPassed = false
            local obj = getObjectFromGUID(PassCards[color])
            if obj.is_face_down == true then
                passed[color] = true
                obj.setName("Passed!")
                Wait.time(function() obj.setLock(true) end, 1)
            end
        end
    end
    return allPlayersPassed
end


-- Toss extra sector 3 tiles for setup --
function tossOuterSectors()
    local s = Sector3Bag.takeObject({rotation = {180,90,0}})
    ExtraS3Bag.putObject(s)
end


-- Draw and annouce each tech tile --
function drawTech()
    if TechBag.getQuantity() < 1 then
        return
    end
    local t = TechBag.takeObject({rotation = {0,270,0}})
    moveTech(t)
    local type = string.sub(t.getDescription(),1,1)
    printToAll(string.format("New %s", t.getName()), tColor[type])
    if type == 'R' then
        Wait.time(drawTech, 0.2, 1)
    end
end


-- Calculate offsets and place tech tiles in their spot --
function moveTech(t)
    local code = t.getDescription()
    local type = string.sub(code,1,1)
    local num = tonumber(string.sub(code,2)) - 1
    local x,y,z = tBase[type].x, tBase[type].y, tBase[type].z
    if type == 'R' then
        if num % 2 ~= 0 then
            z = z + offsetRare
            num = num - 1
        end
        x = x + (offsetRare * num/2)
    else
        z = z + (offsetTech * num)
    end
    t.setPositionSmooth(Vector(x, y+2, z), false, false)
end


-- Stop players from accidentally taking a stack of techs --
-- Also try to fix tiles falling through the player board --
function onObjectPickUp(player, obj)
    if Player[player].lift_height < 0.25 then
        Player[player].lift_height = 0.25
    end
    if obj.tag == "Chip" and obj.getQuantity() > 1 then
        if string.find(obj.getName(), "Tech %-") ~= nil then
            obj.drop()
            obj.setVelocity(Vector(0,0,0))
        end
    end
end


-- Put unchosen reputation tiles back into the bag --
function discardRep(obj)
    if obj ~= nil then
        if obj.getName() == "Reputation" then
            obj.setRotation(Vector(0,270,180))
            ReputationBag.putObject(obj)
            Wait.time(function() ReputationBag.shuffle() end, 0.5, 1)
        end
    end
end


-- Blip the size of sector hexes so they fit together --
function onObjectDrop(_, obj)
    if obj.use_grid == true then
        Wait.condition(
            function() blip(obj) end,
            function() return rest(obj) end,
            2)
    end
end

function blip(obj)
    obj.scale(24/25)
    Wait.time(function() obj.scale(25/24) end, 0.1)
end

function rest(obj)
    if obj ~= nil then return obj.resting end
    return false
end
