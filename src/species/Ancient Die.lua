local AncientGUIDs = {
   normal = {"b42fa9", "4cd844"},
   advanced1 = {"00758b", "25ef0f"},
   advanced2 = {"7e59e2", "e59c9f"},
}

local ancientPositions = {
    positionLeft = {2, 1.2, 30.5},
    positionRight = {-2, 1.2, -30.5}
}

local ancientRotations = {
   rotationLeft = {0, 360, 0},
   rotationRight = {0, 180, 0}
}

local wasteBagObject

function onLoad()
    wasteBagObject = getObjectFromGUID("8b0d5e")
end

function onRandomize(player_color)
    -- Wait until THIS die has settled
    Wait.condition(
        function() handleDie() end,
        function() return self.resting end
    )
end

function handleDie()
    local value = self.getValue()

    if value == 1 or value == 2 then
        actionForOneAndTwo(value)
    elseif value == 3 or value == 4 then
        actionForThreeAndFour(value)
    elseif value == 5 or value == 6 then
        actionForFiveAndSix(value)
    end
end

function actionForOneAndTwo(value)
    print("Valor random: " .. value .. " -> Ancient normal")
    setAncientInPosition(AncientGUIDs.normal[1], true)
    setAncientInPosition(AncientGUIDs.normal[2], false)
    moveOtherToBag(AncientGUIDs.normal[1], AncientGUIDs.normal[2])
end

function actionForThreeAndFour(value)
    print("Valor random: " .. value .. " -> Ancient avanzado I")
	setAncientInPosition(AncientGUIDs.advanced1[1], true)
	setAncientInPosition(AncientGUIDs.advanced1[2], false)
	moveOtherToBag(AncientGUIDs.advanced1[1], AncientGUIDs.advanced1[2])
end

function actionForFiveAndSix(value)
    print("Valor random: " .. value .. " -> Ancient avanzado II")
	setAncientInPosition(AncientGUIDs.advanced2[1], true)
	setAncientInPosition(AncientGUIDs.advanced2[2], false)
	moveOtherToBag(AncientGUIDs.advanced2[1], AncientGUIDs.advanced2[2])
end

function setAncientInPosition(ancientGUID, isFirst)
	local ancientPosition
	local ancientRotation
	local ancientObject 
	if isFirst then
		ancientPosition = ancientPositions.positionLeft
		ancientRotation = ancientRotations.rotationLeft
	else
		ancientPosition = ancientPositions.positionRight
		ancientRotation = ancientRotations.rotationRight
	end
	
    if isInsideBag(ancientGUID) then
        ancientObject = wasteBagObject.takeObject({
        guid = ancientGUID,
        position = ancientPosition,
        rotation = ancientRotation,
        smooth = true
        })
    else
	    ancientObject = getObjectFromGUID(ancientGUID)
        ancientObject.setPosition(ancientPosition)
        ancientObject.setRotation(ancientRotation)
    end
	
end

function isInsideBag(ancientGUID)
    local contents = wasteBagObject.getObjects()
    for _, obj in ipairs(contents) do
        if obj.guid == ancientGUID then
            return true
        end
    end
    return false
end

function moveOtherToBag(ancient1GUID, ancient2GUID)
    for _, guidList in pairs(AncientGUIDs) do
        for _, guid in ipairs(guidList) do
			if not isInsideBag(guid) and guid ~= ancient1GUID and guid ~= ancient2GUID then
				local obj = getObjectFromGUID(guid)
				if obj then
					wasteBagObject.putObject(obj)
				else
					print("Object not found: " .. guid)
				end
			end
        end
    end
end