local ancientDistanceFromCenter = 1.7
local ancientDropHight = 0.6
local discoveryTileDropHight = 0.5
local discoveryTileRotationY = 45
local ancientRotationY = 120
local discoveryTilePile = getObjectFromGUID(Global.getVar("discoveryTilePileGUID"))
local ancientPile = getObjectFromGUID(Global.getVar("ancientPileGUID"))
local facedown = {180, 0 , 0}

function onLoad()
    self.addContextMenuItem("Añadir Discovery Tile", onAddDiscoveryTile)
    self.addContextMenuItem("1 Nave Ancient", onAncientShip)
    self.addContextMenuItem("2 Enjambre Ancient", onDoubleAncientShip)
end

function onAddDiscoveryTile(player_color)
    local player = Player[player_color]
    local playerName = player and player.steam_name or player_color
    print(playerName .." ha añadido discovery tile")
    
	lockIfUnlocked()
    setDiscoveryTile()
end

function onAncientShip(player_color)
	local player = Player[player_color]
    local playerName = player and player.steam_name or player_color
    print(playerName .." ha añadido Nave Ancient")

	lockIfUnlocked()
	setDiscoveryTile()
	setAncient(1)
end

function onDoubleAncientShip(player_color)
	local player = Player[player_color]
    local playerName = player and player.steam_name or player_color
    print(playerName .." ha añadido Un ejambre de Ancients")

	lockIfUnlocked()
	setDiscoveryTile()
	setAncient(2)
end

function setDiscoveryTile()

	local sectorPosition = self.getPosition()
	local discoveryTilePosition = {sectorPosition.x, sectorPosition.y + discoveryTileDropHight, sectorPosition.z}

	local discoveryTile = discoveryTilePile.takeObject({
        position = discoveryTilePosition,
        rotation = facedown,
        smooth   = true
    })

	local sectorRotation = self.getRotation()
	local discoveryTileRotation = discoveryTile.getRotation()
	
	Wait.condition(
        function()
            discoveryTile.setRotationSmooth({discoveryTileRotation.x, sectorRotation.y - discoveryTileRotationY, discoveryTileRotation.z}, false, true)
        end,
        function()
            return discoveryTile.resting
        end
    )
end

function setAncient(numberOfAncients)
	local sectorPosition = self.getPosition()
	local sectorRotation = self.getRotation() 

	local ancientPosition = {sectorPosition.x, sectorPosition.y + ancientDropHight, sectorPosition.z - ancientDistanceFromCenter}
	local ancientRotation = {sectorRotation.x, sectorRotation.y - ancientRotationY, sectorRotation.z}
	
	local ancient = ancientPile.takeObject({
		position = ancientPosition,
		rotation = ancientRotation,
		smooth = true
	})

	if numberOfAncients > 1 then
		local secondAncientPosition = {sectorPosition.x, sectorPosition.y + ancientDropHight, sectorPosition.z + ancientDistanceFromCenter}
		local secondAncient = ancientPile.takeObject({
		position = secondAncientPosition,
		rotation = ancientRotation,
		smooth = true
		})
	end
end


function lockIfUnlocked() 
    if not self.getLock() then
        self.setLock(true)
    end
end