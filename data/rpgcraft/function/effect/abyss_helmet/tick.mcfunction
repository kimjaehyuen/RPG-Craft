# 심연의 투구 | 수중 호흡 + 야간 투시 (깜빡임 방지 위해 야투는 11초 이상 유지)
effect give @s minecraft:water_breathing 3 0 true
execute if score #global rpg.time matches 0 run effect give @s minecraft:night_vision 12 0 true
