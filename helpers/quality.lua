local Quality = {}

function Quality.createQualityRecipes(input)
    local output = {
        to_extend = {}
    }

    if not VOIDCRAFT.void_quality_enabled then
        return output
    end
    if not data.raw.item["s6x-quality-small"] and data.raw.item["s6x-quality-big"] then
        return output
    end

    local signals = settings.startup["s6x-vc-recipe-signals"] and settings.startup["s6x-vc-recipe-signals"].value
    -- local unique = settings.startup["s6x-vc-unique-recipe-names"] and
    --                    settings.startup["s6x-vc-unique-recipe-names"].value

    for _, recipe in ipairs(input.recipes) do
        if recipe.is_vc_base and recipe.vc_qual then
            local quality_recipe = table.deepcopy(recipe)
            quality_recipe.name = recipe.name .. "-qual"
            quality_recipe.subgroup = recipe.subgroup .. "-qual"
            quality_recipe.hide_from_signal_gui = signals ~= "all"
            quality_recipe.vc_qual_base = recipe.name
            quality_recipe.is_vc_base = nil
            quality_recipe.vc_qual = nil
            quality_recipe.vc_fluxize = nil
            quality_recipe.vc_coherize = nil
            quality_recipe.icons[#quality_recipe.icons].icon = "__Voidcraft__/graphics/icons/voidcraft-recipe-qual.png"
            quality_recipe.energy_required = quality_recipe.energy_required * 2

            -- if unique and quality_recipe.base_localised_name then
            --     quality_recipe.localised_name = {"recipe-name.s6x-unique-qual-recipe",
            --                                      quality_recipe.base_localised_name}
            -- else
            quality_recipe.localised_name = {"recipe-name.s6x-qual-recipe", quality_recipe.localised_name}
            -- end

            local small, big = math.floor(recipe.energy_required / 2), 0
            if small < 1 then
                small = 1
            end

            local first = quality_recipe.results[1]
            if first.type == "fluid" then
                small = 1
            else
                small = math.ceil(small * (first.shared_probability.max - first.shared_probability.min))
            end

            while small >= 25 do
                small = small - 25
                big = big + 1
            end

            if big > 0 then
                table.insert(quality_recipe.ingredients, {
                    type = "item",
                    name = "s6x-quality-big",
                    amount = big
                })
            end

            if small > 0 then
                table.insert(quality_recipe.ingredients, {
                    type = "item",
                    name = "s6x-quality-small",
                    amount = small
                })
            end
            table.insert(output.to_extend, quality_recipe)
        end
    end

    return output
end

return Quality
