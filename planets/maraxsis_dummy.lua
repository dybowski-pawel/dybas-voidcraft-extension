assert(mods["maraxsis"], "maraxsis mod is not loaded")
return {
    localised_tech_name = "Maraxsis Void Synthesis",
    planet = "maraxsis",
    planet_tech_name = "maraxsis",
    sciences_required = {"chemical-science-pack"}, -- research node that unlocks/precedes it
    recipes = {{
        recipe_name = "Item a Void Synthesis", -- player-facing display name (localised_name)
        id = "item-a", -- unique internal id (optional; can derive from name)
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
        tier = 2 -- 1, 2, or 3
    }}
}
