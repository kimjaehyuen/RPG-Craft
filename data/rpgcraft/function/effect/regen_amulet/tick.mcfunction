# 재생의 부적 | 2초마다 재생 효과 (은은한 회복)
execute if score #global rpg.time matches 0 run effect give @s minecraft:regeneration 3 0 true
execute if score #global rpg.time matches 0 run particle minecraft:heart ~ ~2.2 ~ 0.2 0.1 0.2 0 1
