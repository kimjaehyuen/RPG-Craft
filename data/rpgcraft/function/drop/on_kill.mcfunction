# 킬을 감지할 때마다 실행 (실행자 = 킬한 플레이어)
advancement revoke @s only rpgcraft:kill_mob

# 0~999 난수 생성 후 확률 판정
execute store result score @s rpg.temp run random value 0..999
execute if score @s rpg.temp < #drop_chance rpg.config run function rpgcraft:drop/roll_item
