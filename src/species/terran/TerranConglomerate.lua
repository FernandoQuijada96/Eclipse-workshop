function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Terran Conglomerate',
        tooltip = 'Seleccionar Terran Conglomerate',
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
        boardGUID      = "548fa5",
        homeSystemGUID = "88d542",
        ambassadorGUID = {"884322", "7b8cff","6201d2"},
        bagGUID        = "a998b6",
        race           = "Terran Conglomerate",
        color          = color,
        shipType       = interceptor,
        startingPlanets = {material = 1, science = 1, money = 1},
        startingResources = {material = 4, science = 3, money = 3},
        extraColonyShipGUID = ""
    })
end
