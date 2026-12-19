assert(mods["maraxsis"], "maraxsis mod is not loaded")
return {
    planet = "maraxsis",
    planet_tech_name = "maraxsis",
    localised_tech_name = {{"Maraxsis Void Synthesis"}},
    sciences_required = {{"chemical-science-pack"}},
    recipes = {{
        recipe_name = "Item a Void Synthesis",
        id = "item-a",
        outputs = {{
            id = "item-a",
            amount = 1,
            is_fluid = true
        }, {
            id = "item-b",
            amount = 50,
            is_fluid = true
        }, {
            id = "item-c",
            amount = 1,
            is_fluid = false
        }, {
            id = "item-d",
            amount = 50,
            is_fluid = true
        }},
        time = 10,
        tier = 2,
        science_group = 1
    }}
}
