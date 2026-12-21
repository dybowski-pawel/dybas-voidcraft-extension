local Modules = require("helpers.modules")
local Variables = require("helpers.variables")
local Recipes = require("helpers.recipes")
local Technologies = require("helpers.technologies")
local Icons = require("helpers.icons")
local Quality = require("helpers.quality")

local to_extend = {}

for _, mod_path in ipairs(Modules) do
    local ok, list = pcall(require, mod_path)
    if not ok then
        if tostring(list):find("mod is not loaded", 1, true) then
            log("INFO [dybas-voidcraft-extension]: " .. tostring(list))
        else
            log("ERROR [dybas-voidcraft-extension]: Failed loading " .. mod_path .. ": " .. tostring(list))
        end
    else
        local source_tech = assert(list.planet_tech_name and data.raw.technology[list.planet_tech_name],
            "Missing source technology for icon: " .. tostring(list.planet_tech_name))

        local tech_name = "dybas-voidcraft-tech-" .. list.planet

        local recipes_result = Recipes.CreateRecipes({
            recipes = list.recipes,
            planet = list.planet,
            probabilities = Variables.PROBABILITIES,
            tier_categories = Variables.TIER_CATEGORIES
        })

        local quality_recipes_result = Quality.CreateQualityRecipes({
            recipes = recipes_result.to_extend
        })

        for tier = 1, 3 do
            VOIDCRAFT.create_auto_groups({{"dybas-planet-" .. list.planet .. "-tier-" .. tier,
                                           "vpz-" .. list.planet .. "-" .. tier}})
        end

        Recipes.ProcessCreatedRecipes(to_extend, recipes_result, quality_recipes_result)

        local icons_result = Icons.CreateIcons(source_tech)

        local technologies_result = Technologies.CreateTechnologies({
            icons = icons_result,
            sciences_required = list.sciences_required,
            recipe_groups = recipes_result.recipe_groups,
            void_science_packs = Variables.VOID_SCIENCE_PACKS,
            tech_name = tech_name,
            localised_tech_name = list.localised_tech_name
        })

        for _, proto in ipairs(technologies_result.to_extend) do
            table.insert(to_extend, proto)
        end
    end
end

if #to_extend > 0 then
    data:extend(to_extend)
end

VOIDCRAFT.setup_quality_factoriopedia_settings()
