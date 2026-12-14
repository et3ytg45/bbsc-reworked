-- Bring back space casino(Reworked)
-- Runs in data-final-fixes so it also applies after other mods have edited recipes.

if not data.raw["recipe"] then
    return
end

-- ---------------------------------------------------------------------------
-- 1. Restore 2.0 quality behaviour: allow quality modules in all three
--    asteroid reprocessing recipes again (2.1 sets allow_quality = false).
-- ---------------------------------------------------------------------------
local reprocessing_recipes = {
    "metallic-asteroid-reprocessing",
    "carbonic-asteroid-reprocessing",
    "oxide-asteroid-reprocessing",
}

for _, recipe_name in pairs(reprocessing_recipes) do
    local recipe = data.raw["recipe"][recipe_name]
    if recipe then
        recipe.allow_quality = true
    end
end

-- ---------------------------------------------------------------------------
-- 2. Restore the 2.0 asteroid crushing recipes so legendary raw-material
--    output per legendary asteroid chunk consumed matches 2.0.
--
-- In 2.0:
--   * normal crushing returned the same asteroid chunk with probability 0.20
--   * advanced crushing returned it with probability 0.05
--   * the returned chunk was multiplied by productivity like any other output
--
-- In 2.1 vanilla:
--   * those probabilities were raised to 0.30 / 0.10
--   * the chunk ingredient and returned chunk are marked ignored_by_stats = 1;
--     because ignored_by_productivity defaults to ignored_by_stats, this also
--     removes the returned chunk from productivity bonus crafts ("lossy catalyst")
-- ---------------------------------------------------------------------------
local crushing_recipes = {
    { name = "metallic-asteroid-crushing",          chunk = "metallic-asteroid-chunk", return_probability = 0.20 },
    { name = "carbonic-asteroid-crushing",          chunk = "carbonic-asteroid-chunk", return_probability = 0.20 },
    { name = "oxide-asteroid-crushing",             chunk = "oxide-asteroid-chunk",    return_probability = 0.20 },
    { name = "advanced-metallic-asteroid-crushing", chunk = "metallic-asteroid-chunk", return_probability = 0.05 },
    { name = "advanced-carbonic-asteroid-crushing", chunk = "carbonic-asteroid-chunk", return_probability = 0.05 },
    { name = "advanced-oxide-asteroid-crushing",    chunk = "oxide-asteroid-chunk",    return_probability = 0.05 },
}

local function restore_2_0_crushing(entry)
    local recipe = data.raw["recipe"][entry.name]
    if not recipe then
        return
    end

    -- Remove the lossy-catalyst marker from the input asteroid chunk.
    for _, ingredient in pairs(recipe.ingredients or {}) do
        if ingredient.type == "item" and ingredient.name == entry.chunk then
            ingredient.ignored_by_stats = nil
        end
    end

    -- Restore the same chunk's return roll and let productivity affect it again.
    for _, product in pairs(recipe.results or {}) do
        if product.type == "item" and product.name == entry.chunk then
            product.independent_probability = entry.return_probability
            product.probability = nil
            product.shared_probability = nil
            product.ignored_by_stats = nil
            product.ignored_by_productivity = nil
        end
    end
end

for _, entry in pairs(crushing_recipes) do
    restore_2_0_crushing(entry)
end
