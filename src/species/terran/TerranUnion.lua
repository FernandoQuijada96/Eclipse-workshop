function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Terran Union',
        tooltip = 'Seleccionar Terran Union',
        function_owner = self,
        position = {0, -0.05, 0},
        rotation = {0, 0, 0},
        width = 800,
        height = 800,
        font_size = 40
    })
end

function onClick(obj, color, alt_click)
    local interceptor = 1
    Global.call("selectSpecie", {
        boardGUID      = "72368d",
        homeSystemGUID = "25c441",
        ambassadorGUID = {"87422d", "6f9917","e47686"},
        bagGUID        = "ff8243",
        race           = "Terran Union",
        color          = color,
        shipType       = interceptor,
        startingPlanets = {material = 1, science = 1, money = 1},
        startingResources = {material = 4, science = 3, money = 3},
        extraColonyShipGUID = ""
    })
end
