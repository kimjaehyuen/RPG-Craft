#!/usr/bin/env python3
"""
RPG-craft 데이터팩 생성 스크립트
- 아이템 7종 × 강화 6단계(+0~+5) 루트 테이블 생성
- 강화(조합창 위 2칸) 감지/실행 함수 생성
- 드롭 굴림(등급 가중치) 함수 생성
- give 함수 생성

실행: python3 tools/generate.py  (저장소 루트에서)
"""
import json, os, shutil

ROOT = os.path.join(os.path.dirname(__file__), "..")
NS = os.path.join(ROOT, "data", "rpgcraft")

MAX_LVL = 5

# ── 등급 정의 ──────────────────────────────────────────────
RARITIES = {
    "common":    {"color": "white",        "kr": "일반",   "stars": "★",     "weight": 40},
    "uncommon":  {"color": "green",        "kr": "고급",   "stars": "★★",    "weight": 30},
    "rare":      {"color": "aqua",         "kr": "희귀",   "stars": "★★★",   "weight": 17},
    "epic":      {"color": "light_purple", "kr": "영웅",   "stars": "★★★★",  "weight": 10},
    "legendary": {"color": "gold",         "kr": "전설",   "stars": "★★★★★", "weight": 3},
}

# ── 아이템 정의 ────────────────────────────────────────────
ITEMS = {
    "gale_leggings": {
        "base": "minecraft:iron_leggings", "name": "질풍의 각반",
        "type": "armor", "rarity": "common", "unbreakable": True,
        "slot_lore": "각반 슬롯에 착용 시 활성화",
        "effect_lore": "신속 효과 부여 (강화 시 강력해짐)",
        "cat_lore": "[방어구 - 각반]",
    },
    "feather_boots": {
        "base": "minecraft:iron_boots", "name": "깃털 신발",
        "type": "armor", "rarity": "common", "unbreakable": True,
        "slot_lore": "신발 슬롯에 착용 시 활성화",
        "effect_lore": "점프 강화 + 낙하 완화 (강화 시 강력해짐)",
        "cat_lore": "[방어구 - 신발]",
    },
    "abyss_helmet": {
        "base": "minecraft:iron_helmet", "name": "심연의 투구",
        "type": "armor", "rarity": "uncommon", "unbreakable": True,
        "slot_lore": "투구 슬롯에 착용 시 활성화",
        "effect_lore": "수중 호흡 + 야간 투시 (+3: 전달체의 힘)",
        "cat_lore": "[방어구 - 투구]",
    },
    "fortress_chestplate": {
        "base": "minecraft:iron_chestplate", "name": "요새의 갑옷",
        "type": "armor", "rarity": "uncommon", "unbreakable": True,
        "slot_lore": "갑옷 슬롯에 착용 시 활성화",
        "effect_lore": "저항 효과 (+5: 흡수 추가)",
        "cat_lore": "[방어구 - 갑옷]",
    },
    "blaze_sword": {
        "base": "minecraft:golden_sword", "name": "화염의 검",
        "type": "sword", "rarity": "rare", "unbreakable": True,
        "slot_lore": "주손에 들면 활성화",
        "effect_lore": "공격 시 대상 점화 (강화 시 지속시간 증가)",
        "cat_lore": "[검]",
    },
    "regen_amulet": {
        "base": "minecraft:amethyst_shard", "name": "재생의 부적",
        "type": "accessory", "rarity": "epic", "unbreakable": False,
        "slot_lore": "인벤토리 좌상단 3칸에 두면 활성화",
        "effect_lore": "체력 재생 (+3: 재생 II)",
        "cat_lore": "[장신구]",
    },
    "fire_orb": {
        "base": "minecraft:magma_cream", "name": "화염 구슬",
        "type": "ability", "rarity": "legendary", "unbreakable": False,
        "slot_lore": "보조손에 들면 활성화",
        "effect_lore": "화염 저항 + 점화 오라 (강화 시 범위 증가)",
        "cat_lore": "[능력]",
    },
}

LVL_COLOR = ["gray", "white", "yellow", "gold", "red", "light_purple"]  # +N 표시 색


def write(path, content):
    full = os.path.join(NS, path)
    os.makedirs(os.path.dirname(full), exist_ok=True)
    with open(full, "w", encoding="utf-8") as f:
        if isinstance(content, (dict, list)):
            json.dump(content, f, ensure_ascii=False, indent=2)
            f.write("\n")
        else:
            f.write(content)


# ══════════════════════════════════════════════════════════
# 1. 루트 테이블: items/<id>/lv<0-5>.json
# ══════════════════════════════════════════════════════════
def gen_loot_tables():
    # 기존 평면 구조 제거
    old = os.path.join(NS, "loot_table", "items")
    if os.path.isdir(old):
        shutil.rmtree(old)

    for iid, it in ITEMS.items():
        r = RARITIES[it["rarity"]]
        for lvl in range(MAX_LVL + 1):
            name_text = it["name"] if lvl == 0 else f'{it["name"]} +{lvl}'
            lore = [
                {"text": f'{r["stars"]} {r["kr"]} ({it["rarity"].upper()})',
                 "color": r["color"], "italic": False},
                {"text": f"강화 단계: +{lvl} / +{MAX_LVL}",
                 "color": LVL_COLOR[lvl], "italic": False},
                {"text": it["slot_lore"], "color": "dark_gray", "italic": False},
                {"text": it["effect_lore"], "color": "gray", "italic": False},
                {"text": it["cat_lore"], "color": "yellow", "italic": False},
            ]
            components = {
                "minecraft:custom_data": {
                    "rpgcraft": {"id": iid, "type": it["type"],
                                 "rarity": it["rarity"], "lvl": lvl}
                },
                "minecraft:custom_name": {"text": name_text,
                                          "color": r["color"], "italic": False},
                "minecraft:lore": lore,
                "minecraft:enchantment_glint_override": True,
                "minecraft:max_stack_size": 1,
            }
            if it["unbreakable"]:
                components["minecraft:unbreakable"] = {}
            table = {
                "pools": [{
                    "rolls": 1,
                    "entries": [{
                        "type": "minecraft:item",
                        "name": it["base"],
                        "functions": [{
                            "function": "minecraft:set_components",
                            "components": components
                        }]
                    }]
                }]
            }
            write(f"loot_table/items/{iid}/lv{lvl}.json", table)


# ══════════════════════════════════════════════════════════
# 2. 드롭 굴림: 등급 가중치 → 등급 내 균등
# ══════════════════════════════════════════════════════════
def gen_drop_roll():
    # 등급별 아이템 목록
    by_rarity = {}
    for iid, it in ITEMS.items():
        by_rarity.setdefault(it["rarity"], []).append(iid)

    total = sum(r["weight"] for r in RARITIES.values())
    lines = [
        "# [자동 생성: tools/generate.py] 드롭 확정! 등급 굴림 (가중치)",
        f"execute store result score @s rpg.temp run random value 0..{total - 1}",
    ]
    acc = 0
    for rid, r in RARITIES.items():
        lo, hi = acc, acc + r["weight"] - 1
        acc += r["weight"]
        lines.append(
            f"execute if score @s rpg.temp matches {lo}..{hi} run function rpgcraft:drop/roll/{rid}")
    lines += [
        "",
        "# 드롭 연출",
        "playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.5",
        "particle minecraft:totem_of_undying ~ ~1 ~ 0.3 0.5 0.3 0.05 30",
    ]
    write("function/drop/roll_item.mcfunction", "\n".join(lines) + "\n")

    # 등급별 굴림 함수
    for rid, r in RARITIES.items():
        items = by_rarity.get(rid, [])
        lines = [f"# [자동 생성] {rid} 등급 아이템 굴림"]
        if len(items) == 1:
            lines.append(f"loot spawn ~ ~ ~ loot rpgcraft:items/{items[0]}/lv0")
        else:
            lines.append(
                f"execute store result score @s rpg.temp run random value 0..{len(items) - 1}")
            for i, iid in enumerate(items):
                lines.append(
                    f"execute if score @s rpg.temp matches {i} run loot spawn ~ ~ ~ loot rpgcraft:items/{iid}/lv0")
        color = r["color"]
        lines.append(
            'tellraw @s [{"text":"[RPG-craft] ","color":"gold"},'
            f'{{"text":"✦ {r["stars"]} {r["kr"]} 등급 아이템이 드롭되었습니다!","color":"{color}"}}]')
        write(f"function/drop/roll/{rid}.mcfunction", "\n".join(lines) + "\n")


# ══════════════════════════════════════════════════════════
# 3. 강화 시스템: 조합창 위 2칸(player.crafting.0/1) 감지
# ══════════════════════════════════════════════════════════
def gen_upgrade():
    # 3-1. 진입 검사 (tick에서 호출) - 두 칸 모두 rpgcraft 아이템일 때만
    write("function/upgrade/detect.mcfunction", "\n".join([
        "# [자동 생성] 조합창 위 2칸에 RPG-craft 아이템이 모두 있으면 강화 검사",
        "execute if items entity @s player.crafting.0 *[custom_data~{rpgcraft:{}}] if items entity @s player.crafting.1 *[custom_data~{rpgcraft:{}}] run function rpgcraft:upgrade/check",
    ]) + "\n")

    # 3-2. 아이템/레벨별 일치 검사
    lines = ["# [자동 생성] 같은 아이템 & 같은 강화 단계인지 검사 (+5는 최대치라 제외)"]
    for iid in ITEMS:
        for lvl in range(MAX_LVL):
            m = f'*[custom_data~{{rpgcraft:{{id:"{iid}",lvl:{lvl}}}}}]'
            lines.append(
                f"execute if items entity @s player.crafting.0 {m} "
                f"if items entity @s player.crafting.1 {m} "
                f"run function rpgcraft:upgrade/do/{iid}_lv{lvl + 1}")
    write("function/upgrade/check.mcfunction", "\n".join(lines) + "\n")

    # 3-3. 강화 실행 함수 (재료 2개 제거 → 좌상단 칸에 +1 아이템 배치)
    for iid, it in ITEMS.items():
        r = RARITIES[it["rarity"]]
        for lvl in range(1, MAX_LVL + 1):
            name_text = f'{it["name"]} +{lvl}'
            lines = [
                f"# [자동 생성] {it['name']} +{lvl - 1} x2 → +{lvl}",
                "item replace entity @s player.crafting.0 with air",
                "item replace entity @s player.crafting.1 with air",
                f"loot replace entity @s player.crafting.0 loot rpgcraft:items/{iid}/lv{lvl}",
                "playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.7 1.4",
                "particle minecraft:enchant ~ ~1.5 ~ 0.4 0.5 0.4 0.5 40",
                'tellraw @s [{"text":"[RPG-craft] ","color":"gold"},'
                f'{{"text":"⚒ 강화 성공! ","color":"green"}},'
                f'{{"text":"{name_text}","color":"{r["color"]}"}}]',
            ]
            write(f"function/upgrade/do/{iid}_lv{lvl}.mcfunction", "\n".join(lines) + "\n")


# ══════════════════════════════════════════════════════════
# 4. 강화 레벨 조회 헬퍼 (효과 스케일링용)
# ══════════════════════════════════════════════════════════
SLOT_OF_TYPE = {
    "sword": ["weapon.mainhand"],
    "ability": ["weapon.offhand"],
    "accessory": ["inventory.0", "inventory.1", "inventory.2"],
}
ARMOR_SLOT = {
    "abyss_helmet": "armor.head",
    "fortress_chestplate": "armor.chest",
    "gale_leggings": "armor.legs",
    "feather_boots": "armor.feet",
}

def gen_get_lvl():
    for iid, it in ITEMS.items():
        slots = [ARMOR_SLOT[iid]] if it["type"] == "armor" else SLOT_OF_TYPE[it["type"]]
        lines = [f"# [자동 생성] {it['name']} 강화 레벨 → @s rpg.lvl 에 저장"]
        lines.append("scoreboard players set @s rpg.lvl 0")
        for lvl in range(1, MAX_LVL + 1):
            for slot in slots:
                m = f'*[custom_data~{{rpgcraft:{{id:"{iid}",lvl:{lvl}}}}}]'
                lines.append(
                    f"execute if items entity @s {slot} {m} run scoreboard players set @s rpg.lvl {lvl}")
        write(f"function/effect/{iid}/get_lvl.mcfunction", "\n".join(lines) + "\n")


# ══════════════════════════════════════════════════════════
# 5. give 함수 (레벨 0 지급 + all)
# ══════════════════════════════════════════════════════════
def gen_give():
    give_dir = os.path.join(NS, "function", "give")
    if os.path.isdir(give_dir):
        shutil.rmtree(give_dir)
    for iid in ITEMS:
        write(f"function/give/{iid}.mcfunction",
              f"loot give @s loot rpgcraft:items/{iid}/lv0\n")
    lines = ["# [자동 생성] 모든 RPG-craft 아이템 지급 (+0, 테스트용)"]
    lines += [f"function rpgcraft:give/{iid}" for iid in ITEMS]
    lines.append('tellraw @s [{"text":"[RPG-craft] ","color":"gold"},{"text":"모든 아이템이 지급되었습니다.","color":"gray"}]')
    write("function/give/all.mcfunction", "\n".join(lines) + "\n")


if __name__ == "__main__":
    gen_loot_tables()
    gen_drop_roll()
    gen_upgrade()
    gen_get_lvl()
    gen_give()
    print("생성 완료!")
