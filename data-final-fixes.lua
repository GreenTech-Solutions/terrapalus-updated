-- data-final-fixes.lua
-- Modifications to base/Space Age prototypes for Terra Palus compatibility

-- The surface conditions are widened just enough to include Terra Palus instead of cleared, which let these entities
-- onto every planet and onto space platforms: what Terra Palus does not meet becomes the bound, the rest stays.
local terrapalus = data.raw.planet and data.raw.planet["terrapalus"]

local function terrapalus_value(property)
    local own = terrapalus and terrapalus.surface_properties and terrapalus.surface_properties[property]
    if own ~= nil then return own end
    local prototype = data.raw["surface-property"] and data.raw["surface-property"][property]
    return prototype and prototype.default_value or 0
end

local function allow_on_terrapalus(entity_type, entity_name)
    if data.raw[entity_type] and data.raw[entity_type][entity_name] then
        local entity = data.raw[entity_type][entity_name]
        ---@diagnostic disable-next-line: undefined-field
        for _, condition in pairs(entity.surface_conditions or {}) do
            local value = terrapalus_value(condition.property)
            if condition.min and value < condition.min then condition.min = value end
            if condition.max and value > condition.max then condition.max = value end
        end
    end
end

---@param planet table
---@param property string
---@return number
local function surface_value(planet, property)
    local own = planet.surface_properties and planet.surface_properties[property]
    if own ~= nil then return own end
    local prototype = data.raw["surface-property"] and data.raw["surface-property"][property]
    return prototype and prototype.default_value or 0
end

---@param target table
---@param planet table
---@return boolean
local function can_place(target, planet)
    if type(target.surface_conditions) ~= "table" or next(target.surface_conditions) == nil then return false end
    for _, condition in pairs(target.surface_conditions) do
        local value = surface_value(planet, condition.property)
        if condition.min and value < condition.min then return false end
        if condition.max and value > condition.max then return false end
    end
    return true
end

---@param targets table
---@param property string
-- The default is 1 because script-created surfaces have no prototype and keep the regular pressure rule.
local function allow_only_here_and_terrapalus(targets, property)
    local eligible_planets = {}
    for _, surface_type in ipairs({"planet", "surface"}) do
        for _, planet in pairs(data.raw[surface_type] or {}) do
            for _, target in pairs(targets) do
                if can_place(target, planet) then
                    eligible_planets[planet] = true
                    break
                end
            end
        end
    end

    for _, surface_type in ipairs({"planet", "surface"}) do
        for _, planet in pairs(data.raw[surface_type] or {}) do
            planet.surface_properties = planet.surface_properties or {}
            local current = planet.surface_properties[property]
            local old_value = current == nil and 1 or current
            if planet == terrapalus then
                if current ~= 1 then
                    planet.surface_properties[property] = 1
                    log("Terra Palus: set " .. planet.name .. " surface property " .. property .. " from "
                        .. tostring(old_value) .. " to 1")
                end
            elseif eligible_planets[planet] then
                if current == 0 then
                    planet.surface_properties[property] = 1
                    log("Terra Palus: set " .. planet.name .. " surface property " .. property .. " from 0 to 1")
                elseif current ~= nil and current ~= 1 then
                    log("Terra Palus: skipped " .. property .. " on " .. planet.name .. "; expected 0 or 1, found "
                        .. tostring(current))
                end
            elseif current == nil or current == 1 then
                planet.surface_properties[property] = 0
                log("Terra Palus: set " .. planet.name .. " surface property " .. property .. " from "
                    .. tostring(old_value) .. " to 0")
            elseif current ~= 0 then
                log("Terra Palus: skipped " .. property .. " on " .. planet.name .. "; expected 0 or 1, found "
                    .. tostring(current))
            end
        end
    end

    for _, target in pairs(targets) do
        if type(target.surface_conditions) == "table" and next(target.surface_conditions) ~= nil then
            for _, condition in pairs(target.surface_conditions) do
                local value = terrapalus_value(condition.property)
                if condition.min and value < condition.min then
                    log("Terra Palus: widened " .. target.name .. " minimum " .. condition.property .. " from "
                        .. condition.min .. " to " .. value)
                    condition.min = value
                end
                if condition.max and value > condition.max then
                    log("Terra Palus: widened " .. target.name .. " maximum " .. condition.property .. " from "
                        .. condition.max .. " to " .. value)
                    condition.max = value
                end
            end
            target.surface_conditions[#target.surface_conditions + 1] = {property = property, min = 1}
            log("Terra Palus: restricted " .. target.name .. " to " .. property .. " >= 1")
        end
    end
end

-- Allow biolab on Terra Palus (enables agricultural science production)
local biolab = data.raw.lab and data.raw.lab["biolab"]
if biolab then
    allow_only_here_and_terrapalus({biolab}, "terrapalus-biolab")
end

-- Allow agricultural tower on Terra Palus
allow_on_terrapalus("agricultural-tower", "agricultural-tower")

-- Allow yumako/jellynut plants (enables farming on Terra Palus)
allow_on_terrapalus("plant", "yumako-tree")
allow_on_terrapalus("plant", "jellystem")

-- In 2.x the captive biter spawner is an assembling-machine, so the old unit-spawner lookup found nothing. Widening its
-- pressure range would also allow it on every planet between 1000 and 2000 hPa; a separate property keeps the earlier scope.
-- Rampant, fixed adds a captive spawner for each of its factions, a copy of the vanilla one named
-- "<faction>-captive-biter-spawner-rampant" (RampantFixed prototypes/SwarmUtils.lua), and those get the same treatment.
local captive_spawners = {}
for name, machine in pairs(data.raw["assembling-machine"] or {}) do
    if (name == "captive-biter-spawner" or name:match("%-captive%-biter%-spawner%-rampant$"))
        and type(machine.surface_conditions) == "table" then
        captive_spawners[#captive_spawners + 1] = machine
    end
end

allow_only_here_and_terrapalus(captive_spawners, "terrapalus-captive-nest")

-- Allow fish breeding (requested by SeymourWilliamsJr)
local fish_breeding = data.raw.recipe and data.raw.recipe["fish-breeding"]
if fish_breeding then
    allow_only_here_and_terrapalus({fish_breeding}, "terrapalus-fish-breeding")
end

require("prototypes.uv-defense-beam")
