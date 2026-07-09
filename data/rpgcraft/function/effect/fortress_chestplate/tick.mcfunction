# 요새의 갑옷 | 저항 (+0~2: I / +3~4: II / +5: II + 흡수)
function rpgcraft:effect/fortress_chestplate/get_lvl
execute if score @s rpg.lvl matches 0..2 run effect give @s minecraft:resistance 3 0 true
execute if score @s rpg.lvl matches 3..5 run effect give @s minecraft:resistance 3 1 true
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 5 run effect give @s minecraft:absorption 30 0 true
