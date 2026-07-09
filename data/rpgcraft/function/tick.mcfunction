# RPG-craft | 매 틱 실행
# ── 전역 타이머 (0~39 순환, 2초 주기 효과용) ────────
scoreboard players add #global rpg.time 1
execute if score #global rpg.time matches 40.. run scoreboard players set #global rpg.time 0

# ── 모든 생존/모험 모드 플레이어의 슬롯 검사 ────────
execute as @a[gamemode=!spectator] at @s run function rpgcraft:slot/check_all
