# 깃털 신발 | 점프 강화 + 낙하 완화 (+3 이상: 점프 III)
function rpgcraft:effect/feather_boots/get_lvl
execute if score @s rpg.lvl matches 0..2 run effect give @s minecraft:jump_boost 3 1 true
execute if score @s rpg.lvl matches 3..5 run effect give @s minecraft:jump_boost 3 2 true
effect give @s minecraft:slow_falling 3 0 true
