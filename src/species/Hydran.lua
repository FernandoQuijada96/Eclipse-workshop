function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Hydran Progress',
        tooltip = 'Seleccionar Hydran Progress',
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
        boardGUID      = "e7e865",
        homeSystemGUID = "6a9040",
        ambassadorGUID = {"348724", "49ae94", "5a96b2"},
        bagGUID        = "32b968",
        race           = "Hydran Progress",
        color          = color,
        shipType       = interceptor,
		startingPlanets = {material = 0, science = 1, money = 1},
		startingResources = {material = 2, science = 6, money = 2},
        extraColonyShipGUID = ""
    })
end
