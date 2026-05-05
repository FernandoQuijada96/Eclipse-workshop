function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Terran Directorate',
        tooltip = 'Seleccionar Terran Directorate',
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
        boardGUID      = "95282c",
        homeSystemGUID = "25eb46",
        ambassadorGUID = {"981f25", "d69816","54d975"},
        bagGUID        = "940641",
        race           = "Terran Directorate",
        color          = color,
        shipType       = interceptor,
        startingPlanets = {material = 1, science = 1, money = 1},
        startingResources = {material = 4, science = 3, money = 3},
        extraColonyShipGUID = ""
    })
end
