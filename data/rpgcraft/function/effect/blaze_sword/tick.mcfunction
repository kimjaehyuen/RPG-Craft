# 화염의 검 | 주손에 들고 있는 동안 매 틱 실행
# 손에 든 동안 은은한 불꽃 파티클 (2초마다, 레벨 높을수록 화려)
execute if score #global rpg.time matches 0 run function rpgcraft:effect/blaze_sword/get_lvl
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 0..2 run particle minecraft:small_flame ~ ~1 ~ 0.2 0.4 0.2 0.005 3
execute if score #global rpg.time matches 0 if score @s rpg.lvl matches 3..5 run particle minecraft:flame ~ ~1 ~ 0.25 0.45 0.25 0.01 6
