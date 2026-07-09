# [자동 생성] 요새의 갑옷 +4 x2 → +5
item replace entity @s player.crafting.0 with air
item replace entity @s player.crafting.1 with air
loot replace entity @s player.crafting.0 loot rpgcraft:items/fortress_chestplate/lv5
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.7 1.4
particle minecraft:enchant ~ ~1.5 ~ 0.4 0.5 0.4 0.5 40
tellraw @s [{"text":"[RPG-craft] ","color":"gold"},{"text":"⚒ 강화 성공! ","color":"green"},{"text":"요새의 갑옷 +5","color":"green"}]
