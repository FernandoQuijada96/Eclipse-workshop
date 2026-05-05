local GuardianGUIDs = {
   normal = {"d2aba2", "3b8a09"},
   advanced1 = {"679eef", "924610"},
   advanced2 = {"549c40", "b4a696"},
}

local guardianPositions = {
    positionLeft = {1.5, 1.2, 28},
    positionRight = {1.5, 1.2, -28}
}

local guardianRotations = {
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
    print("Valor random: " .. value .. " -> Guardian normal")
    setGuardianInPosition(GuardianGUIDs.normal[1], true)
    setGuardianInPosition(GuardianGUIDs.normal[2], false)
    moveOtherToBag(GuardianGUIDs.normal[1], GuardianGUIDs.normal[2])
end

function actionForThreeAndFour(value)
    print("Valor random: " .. value .. " -> Guardian avanzado I")
	setGuardianInPosition(GuardianGUIDs.advanced1[1], true)
	setGuardianInPosition(GuardianGUIDs.advanced1[2], false)
	moveOtherToBag(GuardianGUIDs.advanced1[1], GuardianGUIDs.advanced1[2])
end

function actionForFiveAndSix(value)
    print("Valor random: " .. value .. " -> Guardian avanzado II")
	setGuardianInPosition(GuardianGUIDs.advanced2[1], true)
	setGuardianInPosition(GuardianGUIDs.advanced2[2], false)
	moveOtherToBag(GuardianGUIDs.advanced2[1], GuardianGUIDs.advanced2[2])
end

function setGuardianInPosition(guardianGUID, isFirst)
	local guardianPosition
	local guardianRotation
	local guardianObject 
	if isFirst then
		guardianPosition = guardianPositions.positionLeft
		guardianRotation = guardianRotations.rotationLeft
	else
		guardianPosition = guardianPositions.positionRight
		guardianRotation = guardianRotations.rotationRight
	end
	
    if isInsideBag(guardianGUID) then
        guardianObject = wasteBagObject.takeObject({
        guid = guardianGUID,
        position = guardianPosition,
        rotation = guardianRotation,
        smooth = true
        })
    else
	    guardianObject = getObjectFromGUID(guardianGUID)
        guardianObject.setPosition(guardianPosition)
        guardianObject.setRotation(guardianRotation)
    end
	
end

function isInsideBag(guardianGUID)
    local contents = wasteBagObject.getObjects()
    for _, obj in ipairs(contents) do
        if obj.guid == guardianGUID then
            return true
        end
    end
    return false
end

function moveOtherToBag(guardian1GUID, guardian2GUID)
    for _, guidList in pairs(GuardianGUIDs) do
        for _, guid in ipairs(guidList) do
			if not isInsideBag(guid) and guid ~= guardian1GUID and guid ~= guardian2GUID then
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