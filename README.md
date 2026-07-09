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

### 3. 등급 시스템
아이템은 5개 등급으로 나뉘며, 드롭 시 등급 가중치에 따라 결정됩니다.

| 등급 | 표시 | 색상 | 드롭 가중치 |
|---|---|---|---|
| Common (일반) | ★ | 흰색 | 40% |
| Uncommon (고급) | ★★ | 초록 | 30% |
| Rare (희귀) | ★★★ | 하늘 | 17% |
| Epic (영웅) | ★★★★ | 보라 | 10% |
| Legendary (전설) | ★★★★★ | 금색 | 3% |

### 4. 강화 시스템 (+0 ~ +5)
- 모든 아이템은 **+0강 ~ +5강**까지 존재합니다.
- **같은 아이템 & 같은 강화 단계** 2개를 **인벤토리 조합창(2x2)의 위 2칸**(`player.crafting.0`, `player.crafting.1`)에 올리면 즉시 합성되어 **다음 단계 아이템 1개**가 됩니다.
- 강화 성공 시 모루 사운드 + 인챈트 파티클 + 채팅 알림이 출력됩니다.
- 강화 단계가 높을수록 효과가 강해집니다 (아래 표 참고).

```
예시: 화염의 검 +2  x2  →  화염의 검 +3
```

### 5. 기본 제공 아이템 (7종)

| 아이템 | 카테고리 | 등급 | 베이스 | 효과 (강화 스케일링) |
|---|---|---|---|---|
| 질풍의 각반 | 방어구(각반) | Common | 철 각반 | 신속 I → II(+3) → III(+5) |
| 깃털 신발 | 방어구(신발) | Common | 철 신발 | 점프 II → III(+3), 낙하 완화 |
| 심연의 투구 | 방어구(투구) | Uncommon | 철 투구 | 수중호흡+야간투시, +3부터 전달체의 힘 |
| 요새의 갑옷 | 방어구(갑옷) | Uncommon | 철 갑옷 | 저항 I → II(+3), +5는 흡수 추가 |
| 화염의 검 | 검 | Rare | 금 검 | 점화 3초 → 5초(+2) → 8초(+4), +4부터 추가 마법피해 |
| 재생의 부적 | 장신구 | Epic | 자수정 조각 | 재생 I → II(+3) |
| 화염 구슬 | 능력 | Legendary | 마그마 크림 | 화염저항 + 점화 오라 3블록 → 5(+3) → 7(+5) |

## 📂 파일 구조

```
RPG-craft/
├── pack.mcmeta                          # 팩 메타데이터 (1.21+, format 48)
├── tools/generate.py                    # 반복 파일 자동 생성 스크립트
└── data/
    ├── minecraft/tags/function/         # load/tick 훅
    └── rpgcraft/
        ├── advancement/                 # 킬/공격 감지 발전과제
        ├── tags/entity_type/            # 드롭 대상 몬스터 목록
        ├── loot_table/items/<id>/lv0-5.json   # 아이템 정의 (7종 × 6단계 = 42개)
        └── function/
            ├── load / tick / uninstall
            ├── drop/                    # 확률 판정 → 등급 굴림 → 아이템 굴림
            │   ├── on_kill / roll_item
            │   └── roll/<등급>.mcfunction
            ├── slot/                    # 슬롯별 아이템 감지
            ├── upgrade/                 # 강화 시스템
            │   ├── detect               # 조합창 위 2칸에 rpgcraft 아이템?
            │   ├── check                # 같은 아이템 & 같은 레벨?
            │   └── do/<id>_lv1-5        # 재료 소모 → 상위 아이템 지급
            ├── effect/<id>/             # tick / get_lvl / (on_hit 등)
            └── give/                    # 테스트용 지급 함수
```

## 🚀 설치 방법

1. 이 저장소 전체를 `RPG-craft` 폴더로 묶어 월드의 `datapacks/` 폴더에 복사
2. 게임 내에서 `/reload` 실행
3. `[RPG-craft] 데이터팩이 로드되었습니다.` 메시지 확인

## 🧪 테스트 명령어

```
/function rpgcraft:give/all            # 모든 아이템 지급
/function rpgcraft:give/blaze_sword    # 개별 아이템 지급 (+0)
/loot give @s loot rpgcraft:items/blaze_sword/lv5   # 특정 강화 단계 직접 지급
/scoreboard players set #drop_chance rpg.config 1000   # 드롭 확률 100%로 (테스트)
/function rpgcraft:uninstall           # 스코어보드 정리
```

## ➕ 새 아이템 추가 방법

반복 파일(루트 테이블 42개, 강화 함수 35개 등)은 `tools/generate.py`가 자동 생성합니다.

1. `tools/generate.py`의 `ITEMS` 딕셔너리에 새 아이템 정의 추가 (등급은 `rarity` 필드)
2. `python3 tools/generate.py` 실행 → 루트 테이블 / 드롭 굴림 / 강화 / get_lvl / give 자동 생성
3. `data/rpgcraft/function/effect/<id>/tick.mcfunction` 수동 작성 (효과 구현, `get_lvl` 호출 후 `@s rpg.lvl`로 스케일링)
4. 카테고리에 맞는 `slot/check_*.mcfunction`에 감지 라인 추가

## ⚙️ 기술 노트

- **버전**: Minecraft Java 1.21+ (pack_format 48, 컴포넌트 기반 아이템)
- **아이템 식별**: `minecraft:custom_data` 컴포넌트의 `rpgcraft.id` 값으로 식별 → 이름을 바꿔도(모루) 효과 유지
- **킬 감지**: 발전과제 `player_killed_entity` 트리거 + 즉시 revoke 방식 (반복 감지)
- **공격 감지**: 발전과제 `player_hurt_entity` + 장비 조건 (predicate)
- **전역 타이머**: `#global rpg.time` (0~39 순환) 으로 2초 주기 효과 구현
- **성능**: 슬롯 검사는 `if items entity` (NBT 검사보다 빠름) 사용
- **강화 감지**: `player.crafting.0/1` 슬롯 (인벤토리 2x2 조합창 위 2칸, 24w10a+) 을 매 틱 검사
- **강화 레벨 식별**: `custom_data`의 `rpgcraft.lvl` 값 → `get_lvl` 함수가 `@s rpg.lvl` 점수로 변환
- **코드 생성**: 등급/강화 조합으로 늘어나는 반복 파일은 `tools/generate.py`로 관리
