# [자동 생성] 조합창 위 2칸에 RPG-craft 아이템이 모두 있으면 강화 검사
execute if items entity @s player.crafting.0 *[custom_data~{rpgcraft:{}}] if items entity @s player.crafting.1 *[custom_data~{rpgcraft:{}}] run function rpgcraft:upgrade/check
