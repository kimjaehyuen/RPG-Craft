# 화염의 검으로 공격 성공 시 (실행자 = 공격한 플레이어)
advancement revoke @s only rpgcraft:hit_with_blaze_sword
function rpgcraft:effect/blaze_sword/get_lvl
# 방금 피격당한(HurtTime) 가장 가까운 몹을 점화 대상으로 지정
execute at @s run tag @e[type=!player,distance=..6,nbt={HurtTime:10s},limit=1,sort=nearest] add rpg.burn
execute as @e[tag=rpg.burn,limit=1] at @s run function rpgcraft:effect/blaze_sword/ignite
