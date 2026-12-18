local Variables = {}

Variables.TIER_CATEGORIES = {
    [1] = "voidcrafting",
    [2] = "voidcrafting-advanced",
    [3] = "voidcrafting-exalted"
}

Variables.VOID_SCIENCE_PACKS = {
    [1] = "void-science-pack",
    [2] = "esoteric-science-pack",
    [3] = "celestial-science-pack"
}

Variables.PROBABILITIES = {{
    min = 0.0,
    max = 0.85
}, {
    min = 0.85,
    max = 0.945
}, {
    min = 0.945,
    max = 0.99
}, {
    min = 0.99,
    max = 1
}}

return Variables
