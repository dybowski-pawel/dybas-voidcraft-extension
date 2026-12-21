assert(mods["maraxsis"], "Maraxsis mod is not loaded")
return {
    planet = "maraxsis",
    planet_tech_name = "planet-discovery-maraxsis",
    localised_tech_name = {"Maraxsis Void Synthesis", "Maraxsis Deep Void Synthesis"},
    sciences_required = {{"maraxsis-glassworking"}, {"maraxsis-omega_3"}},
    recipes = {{
        recipe_name = "Glass Pane Void Synthesis",
        id = "glass-panes",
        outputs = {{
            id = "maraxsis-glass-panes",
            amount = 4,
            is_fluid = false
        }, {
            id = "maraxsis-coral",
            amount = 2,
            is_fluid = false
        }, {
            id = "stone",
            amount = 1,
            is_fluid = false
        }, {
            id = "void-crystal",
            amount = 1,
            is_fluid = false
        }},
        time = 10,
        tier = 1,
        science_group = 1
    }, {
        recipe_name = "Saline Water Void Synthesis",
        id = "saline-water",
        outputs = {{
            id = "maraxsis-saline-water",
            amount = 100,
            is_fluid = true
        }, {
            id = "maraxsis-supercritical-steam",
            amount = 50,
            is_fluid = true
        }, {
            id = "maraxsis-coral",
            amount = 1,
            is_fluid = false
        }, {
            id = "void-crystal",
            amount = 1,
            is_fluid = false
        }},
        time = 15,
        tier = 2,
        science_group = 1
    }, {
        recipe_name = "Omega 3 Void Synthesis",
        id = "omega-3",
        outputs = {{
            id = "maraxsis-omega-3",
            amount = 20,
            is_fluid = true
        }, {
            id = "maraxsis-fish-oil",
            amount = 2,
            is_fluid = false
        }, {
            id = "maraxsis-tropical-fish",
            amount = 1,
            is_fluid = false
        }, {
            id = "void-crystal",
            amount = 1,
            is_fluid = false
        }},
        time = 30,
        tier = 3,
        science_group = 2
    }}
}
