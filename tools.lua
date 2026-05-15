-- rodio | Juha (CraftPlay777)
-- Herramientas de rodio: pico,espada,pala,hacha, rastrillo.

local DUR = 100000

local function get_dig_area(pos, player, w, h)
    local dir = player:get_look_dir()
    local hw = math.floor(w / 2)
    local hh = math.floor(h / 2)
    local positions = {}

    if math.abs(dir.y) > 0.7 then
        for dx = -hw, hw do
            for dz = -hh, hh do
                table.insert(positions, {x = pos.x+dx, y = pos.y, z = pos.z+dz})
            end
        end
    elseif math.abs(dir.x) >= math.abs(dir.z) then
        for dy = -hh, hh do
            for dz = -hw, hw do
                table.insert(positions, {x = pos.x, y = pos.y+dy, z = pos.z+dz})
            end
        end
    else
        for dx = -hw, hw do
            for dy = -hh, hh do
                table.insert(positions, {x = pos.x+dx, y = pos.y+dy, z = pos.z})
            end
        end
    end

    return positions
end

local area_digging = {}

minetest.register_on_dignode(function(pos, oldnode, digger)
    if not digger then return end
    if type(digger.is_player) ~= "function" then return end
    if not digger:is_player() then return end
    if type(digger.get_name) ~= "function" then return end

    local pname = digger:get_name()
    if not pname or pname == "" then return end
    if area_digging[pname] then return end

    if type(digger.get_wielded_item) ~= "function" then return end
    local wield_item = digger:get_wielded_item()
    if not wield_item then return end

    local wield = wield_item:get_name()

    local w, h

    if wield == "rodio:pick" then
        w, h = 5, 5
    elseif wield == "rodio:shovel" then
        w, h = 3, 2
    elseif wield == "rodio:hoe" then
        w, h = 5, 5
    else
        return
    end

    if type(digger.get_look_dir) ~= "function" then return end

    area_digging[pname] = true

    for _, p in ipairs(get_dig_area(pos, digger, w, h)) do
        if not (p.x == pos.x and p.y == pos.y and p.z == pos.z) then
            local n = minetest.get_node(p)
            if n.name ~= "air" and n.name ~= "ignore" then
                minetest.remove_node(p)
            end
        end
    end

    area_digging[pname] = nil
end)

-- Pico
minetest.register_tool("rodio:pick", {
    description = "Pico de Rodio",
    inventory_image = "rodio_pick.png",
    tool_capabilities = {
        full_punch_interval = 0.0,
        max_drop_level = 4,
        groupcaps = {
            cracky = {maxlevel = 4, uses = DUR, times = {[1]=0.001, [2]=0.001, [3]=0.001}},
        },
        damage_groups = {fleshy = 8},
    },
})

-- Espada (muerte instantánea)
minetest.register_tool("rodio:sword", {
    description = "Espada de Rodio",
    inventory_image = "rodio_sword.png",
    tool_capabilities = {
        full_punch_interval = 0.0,
        max_drop_level = 1,
        groupcaps = {
            snappy = {maxlevel = 3, uses = DUR, times = {[1]=0.001, [2]=0.001, [3]=0.001}},
        },
        damage_groups = {fleshy = 1},
    },
})

minetest.register_on_punchplayer(function(player, hitter)
    if not hitter or not hitter:is_player() then return end
    if hitter:get_wielded_item():get_name() == "rodio:sword" then
        player:set_hp(0)
    end
end)

-- Parchea on_punch
minetest.after(0, function()
    for name, def in pairs(minetest.registered_entities) do
        local old_on_punch = def.on_punch

        def.on_punch = function(self, puncher, time_from_last_punch, tool_capabilities, dir, damage)
            if puncher and puncher:is_player() then
                local wield = puncher:get_wielded_item()
                if wield and wield:get_name() == "rodio:sword" then
                    self.object:set_hp(0)
                    return
                end
            end
            if old_on_punch then
                return old_on_punch(self, puncher, time_from_last_punch, tool_capabilities, dir, damage)
            end
        end
    end
end)

-- Pala
minetest.register_tool("rodio:shovel", {
    description = "Pala de Rodio",
    inventory_image = "rodio_shovel.png",
    tool_capabilities = {
        full_punch_interval = 0.0,
        max_drop_level = 1,
        groupcaps = {
            crumbly = {maxlevel = 3, uses = DUR, times = {[1]=0.001, [2]=0.001, [3]=0.001}},
            snappy  = {maxlevel = 3, uses = DUR, times = {[1]=0.001, [2]=0.001, [3]=0.001}},
        },
        damage_groups = {fleshy = 5},
    },
})

-- Hacha (velocidad máxima)
minetest.register_tool("rodio:axe", {
    description = "Hacha de Rodio",
    inventory_image = "rodio_axe.png",
    tool_capabilities = {
        full_punch_interval = 0.0,
        max_drop_level = 1,
        groupcaps = {
            choppy = {maxlevel = 3, uses = DUR, times = {[1]=0.001, [2]=0.001, [3]=0.001}},
        },
        damage_groups = {fleshy = 12},
    },
})

local TILLABLE = {
    ["default:dirt"]                        = true,
    ["default:dirt_with_grass"]             = true,
    ["default:dirt_with_snow"]              = true,
    ["default:dirt_with_dry_grass"]         = true,
    ["default:dirt_with_rainforest_litter"] = true,
}

-- pasto y flores de minetest_game a eliminar
local REMOVE = {
    -- pasto
    ["default:grass_1"]     = true,
    ["default:grass_2"]     = true,
    ["default:grass_3"]     = true,
    ["default:grass_4"]     = true,
    ["default:grass_5"]     = true,
    ["default:dry_grass_1"] = true,
    ["default:dry_grass_2"] = true,
    ["default:dry_grass_3"] = true,
    ["default:dry_grass_4"] = true,
    ["default:dry_grass_5"] = true,
    -- flores
    ["flowers:rose"]                 = true,
    ["flowers:tulip"]                = true,
    ["flowers:tulip_black"]          = true,
    ["flowers:dandelion_yellow"]     = true,
    ["flowers:dandelion_white"]      = true,
    ["flowers:viola"]                = true,
    ["flowers:geranium"]             = true,
    ["flowers:chrysanthemum_green"]  = true,
}

minetest.register_tool("rodio:hoe", {
    description = "Rastrillo de Rodio",
    inventory_image = "rodio_hoe.png",
    tool_capabilities = {
        full_punch_interval = 0.0,
    },
    on_use = function(itemstack, user, pointed_thing)
        if pointed_thing.type ~= "node" then return end

        local center = pointed_thing.under

        -- pasada 1: elimina pasto y flores
        for dx = -5, 5 do
            for dz = -5, 5 do
                local p     = {x=center.x+dx, y=center.y,   z=center.z+dz}
                local above = {x=center.x+dx, y=center.y+1, z=center.z+dz}
                if REMOVE[minetest.get_node(p).name] then
                    minetest.remove_node(p)
                end
                if REMOVE[minetest.get_node(above).name] then
                    minetest.remove_node(above)
                end
            end
        end

        -- pasada 2: rastilla la tierra
        for dx = -5, 5 do
            for dz = -5, 5 do
                local p     = {x=center.x+dx, y=center.y,   z=center.z+dz}
                local above = {x=center.x+dx, y=center.y+1, z=center.z+dz}
                if TILLABLE[minetest.get_node(p).name] and
                   minetest.get_node(above).name == "air" then
                    minetest.set_node(p, {name = "farming:soil"})
                    minetest.sound_play("default_dig_crumbly", {pos=p, gain=0.5})
                end
            end
        end

        return itemstack
    end,
})