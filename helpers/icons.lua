local Icons = {}

function Icons.createIcons(source_tech)

    local icons = {}
    if source_tech.icons then
        for _, layer in ipairs(source_tech.icons) do
            table.insert(icons, table.deepcopy(layer))
        end
    elseif source_tech.icon then
        table.insert(icons, {
            icon = source_tech.icon,
            icon_size = source_tech.icon_size or 256
        })
    end

    table.insert(icons, {
        icon = "__core__/graphics/icons/technology/constants/constant-recipe-productivity.png",
        icon_size = 128,
        scale = 0.5,
        shift = {72, -72},
        floating = true
    })

    return icons
end

return Icons
