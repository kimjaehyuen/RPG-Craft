# ⚔️ RPG-craft 데이터팩

마인크래프트 **1.21+** 용 RPG 데이터팩입니다.
몬스터를 처치하면 일정 확률로 특수 아이템이 드롭되고, 그 아이템을 **올바른 슬롯**에 배치하면 데이터팩만의 특수 효과가 발동됩니다.

## 📋 시스템 개요

### 1. 드롭 시스템
- `#rpgcraft:drop_mobs` 태그에 포함된 몬스터를 플레이어가 죽이면 발전과제(`kill_mob`)가 감지
- 기본 드롭 확률: **8%** (1000분율 80, `#drop_chance rpg.config` 점수로 조절 가능)
- 드롭 확정 시 7종 아이템 중 하나가 균등 확률로 몬스터 위치에 드롭

```
확률 변경 예시 (15%로 변경):
/scoreboard players set #drop_chance rpg.config 150
```

### 2. 슬롯 & 활성화 시스템
아이템은 4가지 카테고리로 나뉘며, 지정된 슬롯에 있을 때만 효과가 발동됩니다.

| 카테고리 | 활성화 슬롯 | 슬롯 ID |
|---|---|---|
| ⚔️ 검 | 주손 (오른손) | `weapon.mainhand` |
| 🛡️ 방어구 | 투구/갑옷/각반/신발 슬롯 | `armor.head/chest/legs/feet` |
| 💎 장신구 | 인벤토리 좌상단 3칸 | `inventory.0` ~ `inventory.2` |
| ✨ 능력 | 보조손 (왼손) | `weapon.offhand` |

매 틱 `rpgcraft:slot/check_all`이 각 플레이어의 슬롯을 검사하여, `custom_data`의 `rpgcraft.id`가 일치하는 아이템이 있으면 해당 효과 함수를 실행합니다.

### 3. 기본 제공 아이템 (7종)

| 아이템 | 카테고리 | 베이스 아이템 | 효과 |
|---|---|---|---|
| 화염의 검 | 검 | 금 검 | 공격 시 대상 점화 + 추가 화염 피해 |
| 심연의 투구 | 방어구(투구) | 철 투구 | 수중 호흡 + 야간 투시 |
| 요새의 갑옷 | 방어구(갑옷) | 철 갑옷 | 저항 I |
| 질풍의 각반 | 방어구(각반) | 철 각반 | 신속 I |
| 깃털 신발 | 방어구(신발) | 철 신발 | 점프 강화 II + 낙하 완화 |
| 재생의 부적 | 장신구 | 자수정 조각 | 체력 재생 |
| 화염 구슬 | 능력 | 마그마 크림 | 화염 저항 + 주변 몹 점화 오라 |

## 📂 파일 구조

```
RPG-craft/
├── pack.mcmeta                          # 팩 메타데이터 (1.21+, format 48)
└── data/
    ├── minecraft/tags/function/
    │   ├── load.json                    # 로드 훅
    │   └── tick.json                    # 틱 훅
    └── rpgcraft/
        ├── advancement/
        │   ├── kill_mob.json            # 몬스터 킬 감지
        │   └── hit_with_blaze_sword.json# 화염의 검 공격 감지
        ├── tags/entity_type/
        │   └── drop_mobs.json           # 드롭 대상 몬스터 목록
        ├── loot_table/items/            # 아이템 정의 (7종)
        └── function/
            ├── load.mcfunction          # 스코어보드/설정 초기화
            ├── tick.mcfunction          # 전역 타이머 + 슬롯 검사
            ├── uninstall.mcfunction     # 제거용
            ├── drop/                    # 드롭 확률 판정 & 아이템 굴림
            │   ├── on_kill.mcfunction
            │   └── roll_item.mcfunction
            ├── slot/                    # 슬롯별 아이템 감지
            │   ├── check_all.mcfunction
            │   ├── check_mainhand.mcfunction
            │   ├── check_armor.mcfunction
            │   ├── check_accessory.mcfunction
            │   └── check_offhand.mcfunction
            ├── effect/<아이템id>/        # 아이템별 효과 (tick / on_hit 등)
            └── give/                    # 테스트용 지급 함수
```

## 🚀 설치 방법

1. 이 저장소 전체를 `RPG-craft` 폴더로 묶어 월드의 `datapacks/` 폴더에 복사
2. 게임 내에서 `/reload` 실행
3. `[RPG-craft] 데이터팩이 로드되었습니다.` 메시지 확인

## 🧪 테스트 명령어

```
/function rpgcraft:give/all            # 모든 아이템 지급
/function rpgcraft:give/blaze_sword    # 개별 아이템 지급
/scoreboard players set #drop_chance rpg.config 1000   # 드롭 확률 100%로 (테스트)
/function rpgcraft:uninstall           # 스코어보드 정리
```

## ➕ 새 아이템 추가 방법

1. `data/rpgcraft/loot_table/items/<id>.json` 생성
   - `minecraft:custom_data`에 `{"rpgcraft":{"id":"<id>","type":"sword|armor|accessory|ability"}}` 필수
2. `data/rpgcraft/function/effect/<id>/tick.mcfunction` 생성 (효과 구현)
3. 카테고리에 맞는 `slot/check_*.mcfunction`에 감지 라인 추가
4. `drop/roll_item.mcfunction`에 드롭 항목 추가 (난수 범위도 `0..N`으로 확장)
5. (선택) `give/<id>.mcfunction` 테스트 함수 추가

## ⚙️ 기술 노트

- **버전**: Minecraft Java 1.21+ (pack_format 48, 컴포넌트 기반 아이템)
- **아이템 식별**: `minecraft:custom_data` 컴포넌트의 `rpgcraft.id` 값으로 식별 → 이름을 바꿔도(모루) 효과 유지
- **킬 감지**: 발전과제 `player_killed_entity` 트리거 + 즉시 revoke 방식 (반복 감지)
- **공격 감지**: 발전과제 `player_hurt_entity` + 장비 조건 (predicate)
- **전역 타이머**: `#global rpg.time` (0~39 순환) 으로 2초 주기 효과 구현
- **성능**: 슬롯 검사는 `if items entity` (NBT 검사보다 빠름) 사용
