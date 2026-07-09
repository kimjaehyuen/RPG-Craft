# 재생의 부적 | 2초마다 재생 (+0~2: I / +3~5: II)
execute if score #global rpg.time matches 0 run function rpgcraft:effect/regen_amulet/get_lvl
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 0..2 run effect give @s minecraft:regeneration 3 0 true
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 3..5 run effect give @s minecraft:regeneration 3 1 true
execute if score #global rpg.time matches 0 run particle minecraft:heart ~ ~2.2 ~ 0.2 0.1 0.2 0 1
