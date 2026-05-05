function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Orion Hegemony',
        tooltip = 'Seleccionar Orion Hegemony',
        function_owner = self,
        position = {0, -0.05, 0},
        rotation = {0, 0, 0},
        width = 800,
        height = 800,
        font_size = 40
    })
end

function onClick(obj, color, alt_click)
    local cruiser = 2
    Global.call("selectSpecie", {
        boardGUID      = "f3fd3a",
        homeSystemGUID = "71126f",
        ambassadorGUID = {"273b7c", "bca40c","5b157a"},
        bagGUID        = "ec15e1",
        race           = "Orion Hegemony",
        color          = color,
        shipType       = cruiser, 
        startingPlanets = {material = 1, science = 1, money = 0},
        startingResources = {material = 4, science = 3, money = 3},
        extraColonyShipGUID = ""
    })

end
