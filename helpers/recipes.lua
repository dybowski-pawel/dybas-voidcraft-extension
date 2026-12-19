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
            enabled = false,
            ingredients = {},
            energy_required = recipe.time,
            results = recipe_results,
            main_product = recipe.outputs[1].id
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

return Recipes
