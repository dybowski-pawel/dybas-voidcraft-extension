local Recipes = {}

function Recipes.createRecipes(input)
    local output = {
        recipe_groups = {},
        to_extend = {}
    }

    for i, recipe in ipairs(input.recipes) do
        local recipe_name = "dybas-voidcraft-recipe-" .. input.planet .. "-" .. recipe.id

        Recipes.updateRecipeGroups(output.recipe_groups, {
            recipe = recipe,
            recipe_name = recipe_name
        })

        local recipe_results = Recipes.createRecipeOutput({
            recipe = recipe,
            probabilities = input.probabilities
        })

        table.insert(output.to_extend, {
            type = "recipe",
            name = recipe_name,
            localised_name = {"recipe-name.dybas-voidcraft-recipe-label", recipe.recipe_name},
            category = input.tier_categories[recipe.tier],
            subgroup = "dybas-planet-" .. input.planet .. "-tier-" .. recipe.tier,
            enabled = false,
            ingredients = {},
            energy_required = recipe.time,
            results = recipe_results,
            main_product = recipe.outputs[1].id,
            is_vc = true,
            is_vc_base = true,
            vc_fluxize = true,
            vc_coherize = true,
            vc_qual = true,
            allow_decomposition = false,
            auto_recycle = false,
            allow_productivity = true,
            allow_quality = not recipe.outputs[1].is_fluid,
            always_show_made_in = true,
            hide_from_player_crafting = true,
            hide_from_signal_gui = VOIDCRAFT.hide_from_signal_gui,
            maximum_productivity = 1000
        })

    end
    return output
end

function Recipes.createRecipeOutput(input)
    local recipe_results = {}
    for idx, recipe_output in ipairs(input.recipe.outputs) do
        table.insert(recipe_results, {
            type = recipe_output.is_fluid == true and "fluid" or "item",
            name = recipe_output.id,
            amount = recipe_output.amount,
            shared_probability = {
                min = input.probabilities[idx].min,
                max = input.probabilities[idx].max
            }
        })
    end

    return recipe_results
end

function Recipes.updateRecipeGroups(recipe_groups, input)
    local group_research = recipe_groups[input.recipe.science_group]
    if not group_research then
        group_research = {}
        recipe_groups[input.recipe.science_group] = group_research
    end

    local group_tier = group_research[input.recipe.tier]
    if not group_tier then
        group_tier = {
            effects = {}
        }
        group_research[input.recipe.tier] = group_tier
    end

    table.insert(group_tier.effects, {
        type = "unlock-recipe",
        recipe = input.recipe_name
    })

    return group_research
end

function Recipes.ProcessCreatedRecipes(to_extend, recipes_result, quality_recipes_result)
    for _, proto in ipairs(recipes_result.to_extend) do
        table.insert(to_extend, proto)

        if proto.vc_fluxize then
            local flx = VOIDCRAFT.fluxize(proto)
            if flx then
                table.insert(to_extend, flx)
            end
        end

        if proto.vc_coherize then
            local coh = VOIDCRAFT.coherize(proto)
            if coh then
                table.insert(to_extend, coh)
            end
        end
    end

    for _, proto in ipairs(quality_recipes_result.to_extend) do
        table.insert(to_extend, proto)
    end
end

return Recipes
