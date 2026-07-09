# RPG-craft | 데이터팩 제거용 (수동 실행: /function rpgcraft:uninstall)
scoreboard objectives remove rpg.temp
scoreboard objectives remove rpg.time
scoreboard objectives remove rpg.config
scoreboard objectives remove rpg.lvl
tellraw @a [{"text":"[RPG-craft] ","color":"gold"},{"text":"스코어보드가 정리되었습니다. 데이터팩 파일을 삭제하세요.","color":"gray"}]
