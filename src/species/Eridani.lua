function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Eridani Empire',
        tooltip = 'Seleccionar  Eridani Empire',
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
        boardGUID      = "eeefaa",
        homeSystemGUID = "f6c8f5",
        ambassadorGUID = {"940fbf", "ccac73","d6b595"},
        bagGUID        = "8287d8",
        race           = "Eridani Empire",
        color          = color,
        shipType       = interceptor, 
        startingPlanets = {material = 0, science = 1, money = 1},
        startingResources = {material = 4, science = 2, money = 26},
        extraColonyShipGUID = ""
    })
end
