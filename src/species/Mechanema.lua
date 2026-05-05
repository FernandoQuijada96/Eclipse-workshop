function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Mechanema',
        tooltip = 'Seleccionar Mechanema',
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
        boardGUID      = "0574fa",
        homeSystemGUID = "7dd92e",
        ambassadorGUID = {"0f4dcf","0fba48", "9ba478"},
        bagGUID        = "8ae1e8",
        race           = "Mechanema",
        color          = color,
        shipType       = interceptor, 
        startingPlanets = {material = 0, science = 1, money = 1},
        startingResources = {material = 4, science = 3, money = 3},
        extraColonyShipGUID = ""
    })
end
