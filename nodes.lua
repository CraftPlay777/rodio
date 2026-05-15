-- rodio | Juha (CraftPlay777)
-- Bloque mineral de rodio y bloque decorativo de lingotes.

-- Mineral en el mundo
minetest.register_node("rodio:ore", {
    description = "Mineral de Rodio",
    tiles = {"rodio_ore.png"},
    groups = {cracky = 1, level = 3}, -- nivel 3 mínimo para romperse
    drop = "rodio:mineral",
    sounds = default.node_sound_stone_defaults(),
})

-- Bloque decorativo
minetest.register_node("rodio:block", {
    description = "Bloque de Rodio",
    tiles = {"rodio_block.png"},
    groups = {cracky = 1, level = 3},
    sounds = default.node_sound_stone_defaults(),
})