function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Terran Republic',
        tooltip = 'Seleccionar Terran Republic',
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
        boardGUID      = "5f2596",
        homeSystemGUID = "7a9435",
        ambassadorGUID = "fabcba",
        bagGUID        = "7bf114",
        race           = "Terran Republic",
        color          = color,
        shipType       = interceptor,
        startingPlanets = {material = 1, science = 1, money = 1},
        startingResources = {material = 4, science = 3, money = 3},
        extraColonyShipGUID = ""
    })
end
