# 화염 구슬 | 화염 저항 + 2초마다 점화 오라 (+0~2: 3블록 / +3~4: 5블록 / +5: 7블록)
effect give @s minecraft:fire_resistance 3 0 true
execute if score #global rpg.time matches 0 run function rpgcraft:effect/fire_orb/get_lvl
execute if score #global rpg.time matches 0 run particle minecraft:flame ~ ~1 ~ 1 0.5 1 0.02 15
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 0..2 as @e[type=#rpgcraft:drop_mobs,distance=..3] run data merge entity @s {Fire:40s}
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 3..4 as @e[type=#rpgcraft:drop_mobs,distance=..5] run data merge entity @s {Fire:60s}
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 5 as @e[type=#rpgcraft:drop_mobs,distance=..7] run data merge entity @s {Fire:80s}
