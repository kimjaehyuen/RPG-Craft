# 대상 점화 (실행자 = 피격된 몹, 공격자의 rpg.lvl 참조)
tag @s remove rpg.burn
# 점화 시간: +0~1 = 3초, +2~3 = 5초, +4~5 = 8초
execute if score @p rpg.lvl matches 0..1 run data merge entity @s {Fire:60s}
execute if score @p rpg.lvl matches 2..3 run data merge entity @s {Fire:100s}
execute if score @p rpg.lvl matches 4..5 run data merge entity @s {Fire:160s}
# +4 이상: 추가 마법 피해
execute if score @p rpg.lvl matches 4..5 run damage @s 2 minecraft:magic
particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.05 20
playsound minecraft:item.firecharge.use hostile @a[distance=..16] ~ ~ ~ 0.5 1.2
