function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Terran Allience',
        tooltip = 'Seleccionar Terran Allience',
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
        boardGUID      = "d45229",
        homeSystemGUID = "6f2393",
        ambassadorGUID = {"21f0e2", "1498e1","164677"},
        bagGUID        = "a7ad78",
        race           = "Terran Allience",
        color          = color,
        shipType       = interceptor,
        startingPlanets = {material = 1, science = 1, money = 1},
        startingResources = {material = 4, science = 3, money = 3},
        extraColonyShipGUID = ""
    })
end
