for original_name, value in pairs(Rabbasca.ears_variants) do
    local original = data.raw[value.type][original_name]
    local variant  = data.raw[value.type][value.name]
    if original and variant then
        -- give same ref in case other mods modify any of these on the original
        for _, prop in pairs({ "fluid_boxes", "crafting_categories", "module_slots", "allowed_effects", "inputs", "resistances" }) do
            variant[prop] = original[prop]
        end
    end
end