# 드롭 확정! 아이템 종류 결정 (0~6)
execute store result score @s rpg.temp run random value 0..6

execute if score @s rpg.temp matches 0 run loot spawn ~ ~ ~ loot rpgcraft:items/blaze_sword
execute if score @s rpg.temp matches 1 run loot spawn ~ ~ ~ loot rpgcraft:items/abyss_helmet
execute if score @s rpg.temp matches 2 run loot spawn ~ ~ ~ loot rpgcraft:items/fortress_chestplate
execute if score @s rpg.temp matches 3 run loot spawn ~ ~ ~ loot rpgcraft:items/gale_leggings
execute if score @s rpg.temp matches 4 run loot spawn ~ ~ ~ loot rpgcraft:items/feather_boots
execute if score @s rpg.temp matches 5 run loot spawn ~ ~ ~ loot rpgcraft:items/regen_amulet
execute if score @s rpg.temp matches 6 run loot spawn ~ ~ ~ loot rpgcraft:items/fire_orb

# 드롭 연출
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.5
particle minecraft:totem_of_undying ~ ~1 ~ 0.3 0.5 0.3 0.05 30
tellraw @s [{"text":"[RPG-craft] ","color":"gold"},{"text":"✦ 특별한 아이템이 드롭되었습니다!","color":"aqua"}]
