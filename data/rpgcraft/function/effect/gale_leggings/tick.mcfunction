# 질풍의 각반 | 신속 (+0~2: I / +3~4: II / +5: III)
function rpgcraft:effect/gale_leggings/get_lvl
execute if score @s rpg.lvl matches 0..2 run effect give @s minecraft:speed 3 0 true
execute if score @s rpg.lvl matches 3..4 run effect give @s minecraft:speed 3 1 true
execute if score @s rpg.lvl matches 5 run effect give @s minecraft:speed 3 2 true
