-- rodio | Juha (CraftPlay777)
-- Todas las recetas de crafteo y cocción del mod rodio.

-- Cocción
minetest.register_craft({
    type = "cooking", output = "rodio:lingote 1",
    recipe = "rodio:mineral", cooktime = 30,
})

-- Bloque (3x3)
minetest.register_craft({
    output = "rodio:block",
    recipe = {
        {"rodio:lingote","rodio:lingote","rodio:lingote"},
        {"rodio:lingote","rodio:lingote","rodio:lingote"},
        {"rodio:lingote","rodio:lingote","rodio:lingote"},
    },
})

-- Deshacer bloque
minetest.register_craft({
    output = "rodio:lingote 9",
    recipe = {{"rodio:block"}},
})

-- Pico
minetest.register_craft({
    output = "rodio:pick",
    recipe = {
        {"rodio:lingote","rodio:lingote","rodio:lingote"},
        {"","default:stick",""},
        {"","default:stick",""},
    },
})

-- Espada
minetest.register_craft({
    output = "rodio:sword",
    recipe = {{"rodio:lingote"},{"rodio:lingote"},{"default:stick"}},
})

-- Pala
minetest.register_craft({
    output = "rodio:shovel",
    recipe = {{"rodio:lingote"},{"default:stick"},{"default:stick"}},
})

-- Hacha
minetest.register_craft({
    output = "rodio:axe",
    recipe = {
        {"rodio:lingote","rodio:lingote"},
        {"rodio:lingote","default:stick"},
        {"",             "default:stick"},
    },
})

-- Rastrillo
minetest.register_craft({
    output = "rodio:hoe",
    recipe = {
        {"rodio:lingote","rodio:lingote"},
        {"","default:stick"},
        {"","default:stick"},
    },
})

-- Armaduras
if minetest.get_modpath("3d_armor") then
    minetest.register_craft({
        output = "rodio:helmet_rodio",
        recipe = {
            {"rodio:lingote","rodio:lingote","rodio:lingote"},
            {"rodio:lingote","",             "rodio:lingote"},
        },
    })
    minetest.register_craft({
        output = "rodio:chestplate_rodio",
        recipe = {
            {"rodio:lingote","",             "rodio:lingote"},
            {"rodio:lingote","rodio:lingote","rodio:lingote"},
            {"rodio:lingote","rodio:lingote","rodio:lingote"},
        },
    })
    minetest.register_craft({
        output = "rodio:leggings_rodio",
        recipe = {
            {"rodio:lingote","rodio:lingote","rodio:lingote"},
            {"rodio:lingote","",             "rodio:lingote"},
            {"rodio:lingote","",             "rodio:lingote"},
        },
    })
    minetest.register_craft({
        output = "rodio:boots_rodio",
        recipe = {
            {"rodio:lingote","",             "rodio:lingote"},
            {"rodio:lingote","",             "rodio:lingote"},
        },
    })
end