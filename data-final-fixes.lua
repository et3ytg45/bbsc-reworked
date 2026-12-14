-- This should be obvious, but we never know what other mods are doing
if not data.raw["recipe"] then
    return
end

-- Go through all recipes to be updated
local recipes = {"metallic-asteroid-reprocessing", "carbonic-asteroid-reprocessing", "oxide-asteroid-reprocessing"}
for _, r in pairs(recipes) do
    -- Get the recipe and allow quality if the recipe exists
    local rp = data.raw["recipe"][r]
    if rp then
        rp.allow_quality = true
    end
end
