for _, force in pairs(game.forces) do
    for _, pf in pairs(force.platforms) do
        if pf.surface.get_property("rabbasca-or-space") < 1 then
            pf.surface.set_property("rabbasca-or-space", 1)
            log("Added rabbasca-or-space property to platform "..pf.name)
        end
    end
end