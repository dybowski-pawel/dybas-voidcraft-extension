local Technologies = {}

function Technologies.createTechnologies(input)

    local output = {
        to_extend = {}
    }

    local prerequisites = {}
    for _, science_required in ipairs(input.sciences_required) do
        table.insert(prerequisites, science_required)
    end

    for tier, group in pairs(input.tier_groups) do

        local ingredients = {}
        for t = 1, tier do
            table.insert(ingredients, {input.void_science_packs[t], 1})
        end

        table.insert(output.to_extend, {
            type = "technology",
            name = input.tech_name .. "-tier-" .. tier,
            localised_name = {"technology-name.dybas-voidcraft-tech-label", input.localised_tech_name, tostring(tier)},
            icons = table.deepcopy(input.icons),
            effects = group.effects,
            prerequisites = prerequisites,
            unit = {
                count = 100 * tier,
                ingredients = ingredients,
                time = 30
            }
        })
    end

    return output

end

return Technologies
