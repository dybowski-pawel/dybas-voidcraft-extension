local Recipes = {}

function Recipes.createRecipes(input)

    local output = {
        tier_groups = {},
        to_extend = {}
    }

    for i, recipe in ipairs(input.recipes) do

        local recipe_name = "dybas-voidcraft-recipe-" .. input.planet .. "-" .. recipe.id

        local group = output.tier_groups[recipe.tier]
        if not group then
            group = {
                effects = {}
            }
            output.tier_groups[recipe.tier] = group
        end

        table.insert(group.effects, {
            type = "unlock-recipe",
            recipe = recipe_name
        })

        local recipe_results = {}
        for idx, recipe_output in ipairs(recipe.outputs) do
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

return Recipes
