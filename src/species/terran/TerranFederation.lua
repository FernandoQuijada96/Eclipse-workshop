function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Terran Federation',
        tooltip = 'Seleccionar Terran Federation',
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
        boardGUID      = "ea1cb3",
        homeSystemGUID = "477a78",
        ambassadorGUID = {"55517e", "fe2b35","70618f"},
        bagGUID        = "4809d2",
        race           = "Terran Federation",
        color          = color,
        shipType       = interceptor,
        startingPlanets = {material = 1, science = 1, money = 1},
        startingResources = {material = 4, science = 3, money = 3},
        extraColonyShipGUID = ""
    })
end
