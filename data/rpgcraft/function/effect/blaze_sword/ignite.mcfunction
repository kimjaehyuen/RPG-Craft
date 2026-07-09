# 대상 점화 (실행자 = 피격된 몹)
tag @s remove rpg.burn
data merge entity @s {Fire:60s}
particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.05 20
playsound minecraft:item.firecharge.use hostile @a[distance=..16] ~ ~ ~ 0.5 1.2
