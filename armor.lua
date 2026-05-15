-- rodio | Juha (CraftPlay777)
-- Armadura completa de rodio para 3d_armor + 100 corazones extra + regen cada 5s.

if not minetest.get_modpath("3d_armor") then
    minetest.log("warning", "[rodio] 3d_armor no encontrado, armadura no cargada.")
    return
end

local function reg(name, desc, group_key)
    armor:register_armor("rodio:" .. name, {
        description     = desc,
        inventory_image = "rodio_inv_" .. name .. ".png",
        texture         = "rodio_" .. name .. ".png",
        preview         = "rodio_" .. name .. "_preview.png",
        groups = {
            [group_key] = 1,
            armor_heal  = 10,
            armor_use   = 1,
        },
        armor_groups  = {fleshy = 25},
        damage_groups = {cracky=100, snappy=100, choppy=100, crumbly=100, level=5},
    })
end

reg("helmet_rodio",     "Casco de Rodio",    "armor_head")
reg("chestplate_rodio", "Pechera de Rodio",  "armor_torso")
reg("leggings_rodio",   "Grebas de Rodio",   "armor_legs")
reg("boots_rodio",      "Botas de Rodio",    "armor_feet")

local HP_BASE = 20
local HP_MAX  = 5000  -- 2500 corazones extra + 10 base

local function tiene_set_completo(player)
    local pname = player:get_player_name()
    local inv = minetest.get_inventory({type="detached", name=pname.."_armor"})
    if not inv then
        inv = player:get_inventory()
        if not inv then return false end
    end

    local lista = inv:get_list("armor")
    if not lista then return false end

    local needed = {
        ["rodio:helmet_rodio"]     = false,
        ["rodio:chestplate_rodio"] = false,
        ["rodio:leggings_rodio"]   = false,
        ["rodio:boots_rodio"]      = false,
    }

    for _, stack in ipairs(lista) do
        local n = stack:get_name()
        if needed[n] ~= nil then
            needed[n] = true
        end
    end

    for _, v in pairs(needed) do
        if not v then return false end
    end
    return true
end

local function aplicar_bonus(player)
    local props = player:get_properties()
    if props and props.hp_max ~= HP_MAX then
        player:set_properties({hp_max = HP_MAX})
        player:set_hp(HP_MAX)
    end
end

local function quitar_bonus(player)
    local props = player:get_properties()
    if props and props.hp_max ~= HP_BASE then
        player:set_properties({hp_max = HP_BASE})
        if player:get_hp() > HP_BASE then
            player:set_hp(HP_BASE)
        end
    end
end

minetest.register_on_joinplayer(function(player)
    minetest.after(2, function()
        if not player or not player:is_player() then return end
        if tiene_set_completo(player) then
            aplicar_bonus(player)
        end
    end)
end)

local timer = 0
minetest.register_globalstep(function(dtime)
    timer = timer + dtime
    if timer < 5.0 then return end
    timer = 0

    for _, player in ipairs(minetest.get_connected_players()) do
        if tiene_set_completo(player) then
            aplicar_bonus(player)
            local hp = player:get_hp()
            if hp < HP_MAX then
                player:set_hp(hp + (HP_MAX - hp))
            end
        else
            quitar_bonus(player)
        end
    end
end)

minetest.register_on_leaveplayer(function(player)
    pcall(function()
        player:set_properties({hp_max = HP_BASE})
    end)
end)

-- velocidad con botas de rodio equipadas
local SPEED_BOOST = 5.0 -- multiplicador de velocidad (1.0 = normal)

minetest.register_globalstep(function(dtime)
    for _, player in ipairs(minetest.get_connected_players()) do
        local inv = minetest.get_inventory({
            type = "detached",
            name = player:get_player_name() .. "_armor"
        })
        if not inv then
            inv = player:get_inventory()
        end

        local tiene_botas = false
        if inv then
            local lista = inv:get_list("armor")
            if lista then
                for _, stack in ipairs(lista) do
                    if stack:get_name() == "rodio:boots_rodio" then
                        tiene_botas = true
                        break
                    end
                end
            end
        end

        if tiene_botas then
            player:set_physics_override({speed = SPEED_BOOST})
        else
            player:set_physics_override({speed = 1.0}) -- velocidad normal
        end
    end
end)