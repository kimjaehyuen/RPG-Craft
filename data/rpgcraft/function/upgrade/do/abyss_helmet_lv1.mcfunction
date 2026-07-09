# [자동 생성] 심연의 투구 +0 x2 → +1
item replace entity @s player.crafting.0 with air
item replace entity @s player.crafting.1 with air
loot replace entity @s player.crafting.0 loot rpgcraft:items/abyss_helmet/lv1
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.7 1.4
particle minecraft:enchant ~ ~1.5 ~ 0.4 0.5 0.4 0.5 40
tellraw @s [{"text":"[RPG-craft] ","color":"gold"},{"text":"⚒ 강화 성공! ","color":"green"},{"text":"심연의 투구 +1","color":"green"}]
