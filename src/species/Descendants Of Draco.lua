function onLoad ()
    self.createButton({
        click_function = 'onClick',
        label = 'Seleccionar Descendants Of Draco',
        tooltip = 'Seleccionar Descendants Of Draco',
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
        boardGUID      = "62e738",
        homeSystemGUID = "f21d02",
        ambassadorGUID = {"2c0506", "a7e856", "c452ef"},
        bagGUID        = "47a278",
        race           = "Descendants Of Draco",
        color          = color,
        shipType       = interceptor, 
        startingPlanets = {material = 0, science = 1, money = 1},
        startingResources = {material = 3, science = 4, money = 2},
        extraColonyShipGUID = ""
    })
end
