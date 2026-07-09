# [자동 생성] 요새의 갑옷 강화 레벨 → @s rpg.lvl 에 저장
scoreboard players set @s rpg.lvl 0
execute if items entity @s armor.chest *[custom_data~{rpgcraft:{id:"fortress_chestplate",lvl:1}}] run scoreboard players set @s rpg.lvl 1
execute if items entity @s armor.chest *[custom_data~{rpgcraft:{id:"fortress_chestplate",lvl:2}}] run scoreboard players set @s rpg.lvl 2
execute if items entity @s armor.chest *[custom_data~{rpgcraft:{id:"fortress_chestplate",lvl:3}}] run scoreboard players set @s rpg.lvl 3
execute if items entity @s armor.chest *[custom_data~{rpgcraft:{id:"fortress_chestplate",lvl:4}}] run scoreboard players set @s rpg.lvl 4
execute if items entity @s armor.chest *[custom_data~{rpgcraft:{id:"fortress_chestplate",lvl:5}}] run scoreboard players set @s rpg.lvl 5
