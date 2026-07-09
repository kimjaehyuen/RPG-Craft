# [자동 생성] common 등급 아이템 굴림
execute store result score @s rpg.temp run random value 0..1
execute if score @s rpg.temp matches 0 run loot spawn ~ ~ ~ loot rpgcraft:items/gale_leggings/lv0
execute if score @s rpg.temp matches 1 run loot spawn ~ ~ ~ loot rpgcraft:items/feather_boots/lv0
tellraw @s [{"text":"[RPG-craft] ","color":"gold"},{"text":"✦ ★ 일반 등급 아이템이 드롭되었습니다!","color":"white"}]
