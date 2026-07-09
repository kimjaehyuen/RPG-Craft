# 심연의 투구 | 수중 호흡 + 야간 투시 / +3 이상: 전달체의 힘(수중 채굴)
effect give @s minecraft:water_breathing 3 0 true
execute if score #global rpg.time matches 0 run function rpgcraft:effect/abyss_helmet/get_lvl
execute if score #global rpg.time matches 0 run effect give @s minecraft:night_vision 12 0 true
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 3..5 run effect give @s minecraft:conduit_power 12 0 true
