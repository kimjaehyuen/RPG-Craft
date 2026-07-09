# 보조손: 능력 계열 아이템 활성화
execute if items entity @s weapon.offhand *[custom_data~{rpgcraft:{id:"fire_orb"}}] run function rpgcraft:effect/fire_orb/tick
