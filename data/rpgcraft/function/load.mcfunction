# RPG-craft | 데이터팩 로드 시 1회 실행
# ── 스코어보드 초기화 ─────────────────────────────
scoreboard objectives add rpg.temp dummy
scoreboard objectives add rpg.time dummy
scoreboard objectives add rpg.config dummy
scoreboard objectives add rpg.lvl dummy

# ── 설정값 (fakeplayer 점수로 관리) ────────────────
# 드롭 확률: 1000분율 (80 = 8%)
execute unless score #drop_chance rpg.config = #drop_chance rpg.config run scoreboard players set #drop_chance rpg.config 80

# ── 전역 타이머 초기화 ─────────────────────────────
execute unless score #global rpg.time = #global rpg.time run scoreboard players set #global rpg.time 0

tellraw @a [{"text":"[RPG-craft] ","color":"gold"},{"text":"데이터팩이 로드되었습니다.","color":"gray"}]
