# rodio
Adds rhodium — a rare, extremely powerful material to Minetest Game. All items crafted from rhodium are exceptionally strong, and as a tradeoff, the raw ore is incredibly hard to find and even harder to mine.


## Obtaining Rhodium
Rhodium ore spawns only between layers **-3600 and -3610**, with an extremely low spawn chance. It can only be broken with a **diamond pickaxe** or the **rhodium pickaxe** itself.

Smelting 1 rhodium ore yields **1 rhodium ingot**.


## Items
| Item | Description |
|---|---|
| Rhodium Ore | Extremely rare ore, found only at -3600 to -3610 |
| Raw Rhodium | Dropped when mining the ore |
| Rhodium Ingot | Smelted from raw rhodium (1:1) |
| Rhodium Block | Decorative/storage block, crafted with 9 ingots |


## Tools
All tools share a durability of **100,000 uses** (effectively infinite) and mine at near-instant speed.

| Tool | Special ability |
|---|---|
| Pickaxe | mine with extreme speed |
| Shovel | It is used at maximum speed |
| Axe | Chops wood at maximum speed |
| Hoe | Right-click: tills **11×11** area, removes grass and flowers first |
| Sword | **Instant kill** on any entity or player with a single hit |


## Armor
Requires the **3d_armor** mod.

| Piece | Crafted with |
|---|---|
| Helmet | 5 ingots |
| Chestplate | 8 ingots |
| Leggings | 7 ingots |
| Boots | 4 ingots |

### Full set bonus
Equipping all four pieces grants:

- **+2500 extra hearts** (5.000 HP on top of the base 20)
- **Auto-regen** — every 5 seconds, HP is fully restored to max if below it
- **Speed boost** — boots alone multiply movement speed by 5×


## Notes
- Rhodium is intentionally scarce — its power comes at the cost of accessibility.
- The hoe tills in a flat 11×11 area regardless of the direction you are facing.
- The sword instant-kill patches all registered entity `on_punch` callbacks at load time.
- Armor speed boost applies as long as the boots are equipped, regardless of the other pieces.
- 3d_armor is optional — all tools and nodes work without it.

--- 
**Author:** Juha (CraftPlay777)
**License:** MIT
