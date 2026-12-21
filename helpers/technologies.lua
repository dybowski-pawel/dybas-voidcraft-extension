local Technologies = {}

function Technologies.CreateTechnologies(input)
    local output = {
        to_extend = {}
    }

    for idx, sciences_required in ipairs(input.sciences_required) do

        for tier, group in pairs(input.recipe_groups[idx]) do

            local prerequisites = {}
            for _, science_required in ipairs(sciences_required) do
                table.insert(prerequisites, science_required)
            end

            if tier == 1 then
                table.insert(prerequisites, "s6x-void-science-pack")
            elseif tier == 2 then
                table.insert(prerequisites, "s6x-esoteric-science-pack")
                table.insert(prerequisites, "s6x-voidworks-advanced")
            elseif tier == 3 then
                table.insert(prerequisites, "s6x-celestial-science-pack")
                table.insert(prerequisites, "s6x-voidworks-top")
            end

            local ingredients = {}
            for t = 1, tier do
                table.insert(ingredients, {input.void_science_packs[t], 1})
            end

            table.insert(output.to_extend, {
                type = "technology",
                name = input.tech_name .. "-group-" .. idx .. "-tier-" .. tier,
                localised_name = {"technology-name.dybas-voidcraft-tech-label", input.localised_tech_name[idx],
                                  tostring(tier)},
                icons = table.deepcopy(input.icons),
                effects = group.effects,
                prerequisites = prerequisites,
                unit = {
                    count = 300 * tier,
                    ingredients = ingredients,
                    time = 30 * tier
                },
                order = "dybas-" .. input.planet .. "-" .. idx .. "-" .. tier
            })
        end
    end
    return output
end

return Technologies
