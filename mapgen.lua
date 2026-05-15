-- rodio | Juha (CraftPlay777)
-- Generación del mineral de rodio entre y-3610 y y-3600 (muy raro)

minetest.register_ore({
    ore_type       = "scatter",
    ore            = "rodio:ore",
    wherein        = "default:stone",
    clust_scarcity = 99999,  -- 1 clúster por ~99999 nodos de piedra
    clust_num_ores = 2,      -- 2 nodos de rodio por clúster
    clust_size     = 3,
    y_min          = -3610,
    y_max          = -3600,
})