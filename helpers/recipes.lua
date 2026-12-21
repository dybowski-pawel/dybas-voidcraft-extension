local Recipes = {}

function Recipes.CreateRecipes(input)
    local output = {
        recipe_groups = {},
        to_extend = {}
    }

    for i, recipe in ipairs(input.recipes) do
        local recipe_name = "dybas-voidcraft-recipe-" .. input.planet .. "-" .. recipe.id

        Recipes.UpdateRecipeGroups(output.recipe_groups, {
            recipe = recipe,
            recipe_name = recipe_name
        })

        local recipe_results = Recipes.CreateRecipeOutput({
            recipe = recipe,
            probabilities = input.probabilities
        })

        table.insert(output.to_extend, {
            type = "recipe",
            name = recipe_name,
            localised_name = {"recipe-name.dybas-voidcraft-recipe-label", recipe.recipe_name},
            categories = {input.tier_categories[recipe.tier]},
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
            maximum_productivity = 1000,
            icons = Recipes.CreateRecipeIcon(recipe.outputs[1]),
            vc_correct_categories = {input.tier_categories[recipe.tier]},
            castra_prime_ignore = true,
            auto_enrich = false
        })

    end
    return output
end

function Recipes.CreateRecipeOutput(input)
    local recipe_results = {}
    for idx, recipe_output in ipairs(input.recipe.outputs) do
        table.insert(recipe_results, {
            type = recipe_output.is_fluid == true and "fluid" or "item",
            name = recipe_output.id,
            amount = recipe_output.amount,
            shared_probability = {
                min = input.probabilities[idx].min,
                max = input.probabilities[idx].max
            },
            show_details_in_recipe_tooltip = false,
            always_fresh = true
        })
    end

    Recipes.AssignFluidboxIndexes(recipe_results)

    return recipe_results
end

function Recipes.AssignFluidboxIndexes(recipe_results)
    local fluids = {}
    for _, result in ipairs(recipe_results) do
        if result.type == "fluid" then
            table.insert(fluids, result)
        end
    end

    if #fluids == 1 then
        fluids[1].fluidbox_index = 1
    elseif #fluids >= 2 then
        for index, result in ipairs(fluids) do
            result.fluidbox_index = index + 1
        end

    end
end

function Recipes.UpdateRecipeGroups(recipe_groups, input)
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

local ITEM_TYPES = {"item", "tool", "module", "capsule", "ammo", "gun", "armor", "repair-tool", "item-with-entity-data",
                    "rail-planner", "space-platform-starter-pack"}

function Recipes.CreateRecipeIcon(output)
    local proto
    local tables = output.is_fluid and {"fluid"} or ITEM_TYPES
    for _, item_type in ipairs(tables) do
        proto = data.raw[item_type] and data.raw[item_type][output.id]
        if proto then
            break
        end
    end
    assert(proto, "no prototype found for recipe output: " .. tostring(output.id))

    local icons = {}

    if proto.icons then
        for _, layer in ipairs(proto.icons) do
            local copy = table.deepcopy(layer)
            copy.icon_size = copy.icon_size or proto.icon_size or 64
            table.insert(icons, copy)
        end
    else
        table.insert(icons, {
            icon = proto.icon,
            icon_size = proto.icon_size or 64
        })
    end

    table.insert(icons, {
        icon = "__Voidcraft__/graphics/icons/voidcraft-recipe.png",
        icon_size = 64
    })

    return icons
end

return Recipes
