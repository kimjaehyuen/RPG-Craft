# [자동 생성] 화염 구슬 강화 레벨 → @s rpg.lvl 에 저장
scoreboard players set @s rpg.lvl 0
execute if items entity @s weapon.offhand *[custom_data~{rpgcraft:{id:"fire_orb",lvl:1}}] run scoreboard players set @s rpg.lvl 1
execute if items entity @s weapon.offhand *[custom_data~{rpgcraft:{id:"fire_orb",lvl:2}}] run scoreboard players set @s rpg.lvl 2
execute if items entity @s weapon.offhand *[custom_data~{rpgcraft:{id:"fire_orb",lvl:3}}] run scoreboard players set @s rpg.lvl 3
execute if items entity @s weapon.offhand *[custom_data~{rpgcraft:{id:"fire_orb",lvl:4}}] run scoreboard players set @s rpg.lvl 4
execute if items entity @s weapon.offhand *[custom_data~{rpgcraft:{id:"fire_orb",lvl:5}}] run scoreboard players set @s rpg.lvl 5
