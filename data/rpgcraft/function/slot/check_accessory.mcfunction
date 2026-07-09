# 인벤토리 좌상단 3칸 중 하나라도 장신구가 있으면 활성화
execute if items entity @s inventory.0 *[custom_data~{rpgcraft:{id:"regen_amulet"}}] run function rpgcraft:effect/regen_amulet/tick
execute unless items entity @s inventory.0 *[custom_data~{rpgcraft:{id:"regen_amulet"}}] if items entity @s inventory.1 *[custom_data~{rpgcraft:{id:"regen_amulet"}}] run function rpgcraft:effect/regen_amulet/tick
execute unless items entity @s inventory.0 *[custom_data~{rpgcraft:{id:"regen_amulet"}}] unless items entity @s inventory.1 *[custom_data~{rpgcraft:{id:"regen_amulet"}}] if items entity @s inventory.2 *[custom_data~{rpgcraft:{id:"regen_amulet"}}] run function rpgcraft:effect/regen_amulet/tick
