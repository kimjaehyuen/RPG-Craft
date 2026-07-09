# 화염 구슬 | 화염 저항 + 2초마다 주변 몹에게 불꽃 오라 데미지
effect give @s minecraft:fire_resistance 3 0 true
execute if score #global rpg.time matches 0 run particle minecraft:flame ~ ~1 ~ 1 0.5 1 0.02 15
execute if score #global rpg.time matches 0 as @e[type=#rpgcraft:drop_mobs,distance=..3] run data merge entity @s {Fire:40s}
