local GcdsGUIDs = {
   normal = {"46f125", "5dd870"},
   advanced1 = {"b96b01", "6fcaae"},
   advanced2 = {"f65e80", "4406b3"},
}

local gcdsPositions = {
	positionLeft = {-2, 1.2, 28},
	positionRight = {5, 1.2, -28}
}

local gcdsRotations = {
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
    print("Valor random: " .. value .. " -> GCDS normal")
	setGcdsInPosition(GcdsGUIDs.normal[1], true)
	setGcdsInPosition(GcdsGUIDs.normal[2], false)
	moveOtherToBag(GcdsGUIDs.normal[1], GcdsGUIDs.normal[2])
end

function actionForThreeAndFour(value)
    print("Valor random: " .. value .. " -> GCDS avanzado I")
	setGcdsInPosition(GcdsGUIDs.advanced1[1], true)
	setGcdsInPosition(GcdsGUIDs.advanced1[2], false)
	moveOtherToBag(GcdsGUIDs.advanced1[1], GcdsGUIDs.advanced1[2])
end

function actionForFiveAndSix(value)
    print("Valor random: " .. value .. " -> GCDS avanzado II")
	setGcdsInPosition(GcdsGUIDs.advanced2[1], true)
	setGcdsInPosition(GcdsGUIDs.advanced2[2], false)
	moveOtherToBag(GcdsGUIDs.advanced2[1], GcdsGUIDs.advanced2[2])
end

function setGcdsInPosition(gcdsGUID, isFirst)
	local gcdsPosition
	local gcdsRotation
	local gcdsObject 
	if isFirst then
		gcdsPosition = gcdsPositions.positionLeft
		gcdsRotation = gcdsRotations.rotationLeft
	else
		gcdsPosition = gcdsPositions.positionRight
		gcdsRotation = gcdsRotations.rotationRight
	end
	
    if isInsideBag(gcdsGUID) then
        gcdsObject = wasteBagObject.takeObject({
        guid = gcdsGUID,
        position = gcdsPosition,
        rotation = gcdsRotation,
        smooth = true
        })
    else
	    gcdsObject = getObjectFromGUID(gcdsGUID)
        gcdsObject.setPosition(gcdsPosition)
        gcdsObject.setRotation(gcdsRotation)
    end
	
end

function isInsideBag(gcdsGUID)
    local contents = wasteBagObject.getObjects()
    for _, obj in ipairs(contents) do
        if obj.guid == gcdsGUID then
            return true
        end
    end
    return false
end

function moveOtherToBag(gcds1GUID, gcds2GUID)
    for _, guidList in pairs(GcdsGUIDs) do
        for _, guid in ipairs(guidList) do
			if not isInsideBag(guid) and guid ~= gcds1GUID and guid ~= gcds2GUID then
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