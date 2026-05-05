function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Planta',
        tooltip = 'Seleccionar Planta',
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
        boardGUID      = "65f77f",
        homeSystemGUID = "e104c4",
        ambassadorGUID = {"4dcf43","4a7f3b","6e1ebe"},
        bagGUID        = "fc4f8b",
        race           = "Planta",
        color          = color,
        shipType       = interceptor, 
        startingPlanets = {material = 1, science = 1, money = 0},
        startingResources = {material = 4, science = 3, money = 2},
        extraColonyShipGUID = "8db1b0"
    })
end
