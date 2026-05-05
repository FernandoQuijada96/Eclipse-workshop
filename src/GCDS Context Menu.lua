local discoveryTileDropHight = 0.25
local discoveryTileRotationY = 45
local discoveryTilePile = getObjectFromGUID(Global.getVar("discoveryTilePileGUID"))
local facedown = {180, 0 , 0}

function onLoad()
    self.addContextMenuItem("Añadir Discovery Tile", onAddDiscoveryTile)
end

function onAddDiscoveryTile(player_color)
    local player = Player[player_color]
    local playerName = player and player.steam_name or player_color
    print(playerName .." ha añadido discovery tile al Galactic Center Defense System")
    
    setDiscoveryTile()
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