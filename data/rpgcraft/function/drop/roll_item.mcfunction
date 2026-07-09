# [자동 생성: tools/generate.py] 드롭 확정! 등급 굴림 (가중치)
execute store result score @s rpg.temp run random value 0..99
execute if score @s rpg.temp matches 0..39 run function rpgcraft:drop/roll/common
execute if score @s rpg.temp matches 40..69 run function rpgcraft:drop/roll/uncommon
execute if score @s rpg.temp matches 70..86 run function rpgcraft:drop/roll/rare
execute if score @s rpg.temp matches 87..96 run function rpgcraft:drop/roll/epic
execute if score @s rpg.temp matches 97..99 run function rpgcraft:drop/roll/legendary

# 드롭 연출
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.5
particle minecraft:totem_of_undying ~ ~1 ~ 0.3 0.5 0.3 0.05 30
