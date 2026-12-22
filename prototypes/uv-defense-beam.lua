-- The personal UV turret uses the vanilla laser beam, so on_entity_damaged cannot distinguish its hits
-- from other player damage (control.lua:359-397). Give this weapon its own script effect instead.
local laser_beam = data.raw.beam and data.raw.beam["laser-beam"]
if not laser_beam then
    log("Terra Palus: cannot create terrapalus-uv-defense-beam because base laser-beam is missing")
    return
end

local beam = table.deepcopy(laser_beam)
beam.name = "terrapalus-uv-defense-beam"

local delivery = beam.action and beam.action.action_delivery
local target_effects = delivery and delivery.target_effects
if type(beam.action) == "table" and beam.action.type == "direct"
    and type(delivery) == "table" and type(target_effects) == "table" then
    if target_effects.type then
        target_effects = {target_effects}
        delivery.target_effects = target_effects
    end

    target_effects[#target_effects + 1] = {
        type = "script",
        effect_id = "terrapalus-uv-defense-hit",
    }
else
    local actions = beam.action
    if type(actions) ~= "table" then
        actions = {}
    elseif actions.type then
        actions = {actions}
    end

    actions[#actions + 1] = {
        type = "direct",
        action_delivery = {
            type = "instant",
            target_effects = {{
                type = "script",
                effect_id = "terrapalus-uv-defense-hit",
            }},
        },
    }
    beam.action = actions
end

data:extend({beam})
log("Terra Palus: created terrapalus-uv-defense-beam from base laser-beam")
