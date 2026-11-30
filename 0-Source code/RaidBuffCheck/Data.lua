--[[
================================================================================
文件名称：Data.lua
模块职责：定义魔兽世界泰坦重铸时光服（3.80.2 / WLK 天赋体系）的：
          1. 职业专精名称与职责映射表；
          2. 职业自携光环反推专精表（未检视天赋时的实时辅助识别）；
          3. 角色职责判断函数（坦克/治疗/近战/远程）；
          4. 全部 28 项团队增益/易伤条目及其职业、天赋 SpellID 与光环规则。
加载顺序：第 2 个加载。
================================================================================
]]

local _, ns = ...
local RBC = ns.RBC

-- 职业简称与专精名称表（泰坦重铸时光服 3.80.2 / WLK 天赋体系）
RBC.SPEC_NAMES = {
    DEATHKNIGHT = { [1] = "血DK(T)", [2] = "冰DK", [3] = "邪DK", [4] = "血DK(DPS)" },
    DRUID       = { [1] = "鸟德", [2] = "野德", [3] = "奶德" },
    HUNTER      = { [1] = "兽王猎", [2] = "射击猎", [3] = "生存猎" },
    MAGE        = { [1] = "奥法", [2] = "火法", [3] = "冰法" },
    PALADIN     = { [1] = "奶骑", [2] = "防骑", [3] = "惩戒骑", [4] = "惩戒骑" },
    PRIEST      = { [1] = "戒律牧", [2] = "神牧", [3] = "暗牧" },
    ROGUE       = { [1] = "刺杀贼", [2] = "战斗贼", [3] = "敏锐贼" },
    SHAMAN      = { [1] = "元素萨", [2] = "增强萨", [3] = "奶萨" },
    WARLOCK     = { [1] = "痛苦术", [2] = "恶魔术", [3] = "毁灭术" },
    WARRIOR     = { [1] = "武器战", [2] = "狂暴战", [3] = "防战" },
}

-- 职业职责映射（用于未读取到天赋树时的角色辅助判断）
RBC.TALENT_TO_ROLE = {
    WARRIOR     = { { role = "DAMAGER", dps = 1 }, { role = "DAMAGER", dps = 1 }, { role = "TANK", dps = 0 } },
    SHAMAN      = { { role = "DAMAGER", dps = 2 }, { role = "DAMAGER", dps = 1 }, { role = "HEALER", dps = 0 } },
    HUNTER      = { { role = "DAMAGER", dps = 2 }, { role = "DAMAGER", dps = 2 }, { role = "DAMAGER", dps = 2 } },
    ROGUE       = { { role = "DAMAGER", dps = 1 }, { role = "DAMAGER", dps = 1 }, { role = "DAMAGER", dps = 1 } },
    MAGE        = { { role = "DAMAGER", dps = 2 }, { role = "DAMAGER", dps = 2 }, { role = "DAMAGER", dps = 2 } },
    WARLOCK     = { { role = "DAMAGER", dps = 2 }, { role = "DAMAGER", dps = 2 }, { role = "DAMAGER", dps = 2 } },
    PRIEST      = { { role = "HEALER",  dps = 0 }, { role = "HEALER",  dps = 0 }, { role = "DAMAGER", dps = 2 } },
    DEATHKNIGHT = { { role = "TANK",    dps = 0 }, { role = "DAMAGER", dps = 1 }, { role = "DAMAGER", dps = 1 }, { role = "DAMAGER", dps = 1 } },
    PALADIN     = { { role = "HEALER",  dps = 0 }, { role = "TANK",    dps = 0 }, { role = "DAMAGER", dps = 1 }, { role = "DAMAGER", dps = 1 } },
    DRUID       = { { role = "DAMAGER", dps = 2 }, { role = nil,       dps = 0 }, { role = "HEALER",  dps = 0 } },
}

-- 职业自携光环反推专精（未检视天赋前的实时辅助识别）
RBC.SELF_AURA_SPEC = {
    [24858] = { class = "DRUID",       spec = 1 }, -- 枭兽形态
    [33891] = { class = "DRUID",       spec = 3 }, -- 生命之树
    [15473] = { class = "PRIEST",      spec = 3 }, -- 暗影形态
    [47240] = { class = "WARLOCK",     spec = 2 }, -- 恶魔契约
    [53138] = { class = "DEATHKNIGHT", spec = 1 }, -- 憎恶之力
    [55610] = { class = "DEATHKNIGHT", spec = 2 }, -- 强化冰冷之爪
    [19506] = { class = "HUNTER",      spec = 2 }, -- 强击光环
    [30809] = { class = "SHAMAN",      spec = 2 }, -- 怒火释放
    [51470] = { class = "SHAMAN",      spec = 1 }, -- 元素之誓
    [29801] = { class = "WARRIOR",     spec = 2 }, -- 暴怒
    [17007] = { class = "DRUID",       spec = 2 }, -- 兽群领袖
    [24932] = { class = "DRUID",       spec = 2 }, -- 强化兽群领袖
}

local function ClassSource(classFile, label)
    return RBC.ColorByClass(classFile, label)
end

local function JoinSources(...)
    return table.concat({ ... }, "/")
end

-- 角色判定辅助函数（参考 TuanJian 泰坦重铸时光服阈值：15000 蓝量区分近战/法系混合职业）
local TITAN_MANA_THRESHOLD = 15000

function RBC.IsTank(member)
    local spec = RBC.GetMemberSpec(member)
    if spec then
        local info = RBC.TALENT_TO_ROLE[member.class] and RBC.TALENT_TO_ROLE[member.class][spec]
        if info and info.role == "TANK" then
            return true
        elseif member.class == "DRUID" and spec == 2 and (member.combatRole == "TANK" or member.role == "MAINTANK") then
            return true
        end
    else
        if member.role == "MAINTANK" or member.combatRole == "TANK" then
            return true
        end
    end
    return false
end

function RBC.IsHealer(member)
    local spec = RBC.GetMemberSpec(member)
    if spec then
        local info = RBC.TALENT_TO_ROLE[member.class] and RBC.TALENT_TO_ROLE[member.class][spec]
        if info and info.role == "HEALER" then
            return true
        end
    else
        if member.role ~= "MAINTANK" and member.combatRole == "HEALER" then
            return true
        end
    end
    return false
end

function RBC.IsMelee(member)
    local spec = RBC.GetMemberSpec(member)
    if spec then
        local info = RBC.TALENT_TO_ROLE[member.class] and RBC.TALENT_TO_ROLE[member.class][spec]
        if info and info.dps == 1 then
            return true
        elseif member.class == "DRUID" and spec == 2 and member.combatRole == "DAMAGER" then
            return true
        end
    else
        if (member.class == "SHAMAN" or member.class == "DRUID")
            and member.unit and UnitExists(member.unit)
            and UnitPowerMax(member.unit, 0) > 0
            and UnitPowerMax(member.unit, 0) < TITAN_MANA_THRESHOLD
            and member.combatRole == "DAMAGER" then
            return true
        end
        if member.role ~= "MAINTANK" and member.combatRole == "DAMAGER"
            and (member.class == "DEATHKNIGHT" or member.class == "PALADIN"
                or member.class == "WARRIOR" or member.class == "ROGUE") then
            return true
        end
    end
    return false
end

function RBC.IsCaster(member)
    local spec = RBC.GetMemberSpec(member)
    if spec then
        local info = RBC.TALENT_TO_ROLE[member.class] and RBC.TALENT_TO_ROLE[member.class][spec]
        if info and info.dps == 2 then
            return true
        end
    else
        if (member.class == "SHAMAN" or member.class == "DRUID")
            and member.unit and UnitExists(member.unit)
            and UnitPowerMax(member.unit, 0) >= TITAN_MANA_THRESHOLD
            and member.combatRole == "DAMAGER" then
            return true
        end
        if member.role ~= "MAINTANK" and member.combatRole == "DAMAGER"
            and (member.class == "HUNTER" or member.class == "MAGE"
                or member.class == "WARLOCK" or member.class == "PRIEST") then
            return true
        end
    end
    return false
end

local function IsFeral(member)
    return RBC.IsMelee(member) or RBC.IsTank(member)
end

local function IsDeathKnightRole(member)
    return RBC.IsMelee(member) or RBC.IsTank(member)
end

local function IsPaladinTank(member)
    return RBC.IsTank(member)
end

local function IsPriestHealer(member)
    return RBC.IsHealer(member)
end

local function Provider(classFile, talents, fallback, possible, talentSpellIDs, auraSpellIDs)
    return {
        class = classFile,
        talents = talents,
        fallback = fallback,
        possible = possible,
        talentSpellIDs = talentSpellIDs,
        auraSpellIDs = auraSpellIDs,
    }
end

function RBC.InitData()
    -- 物理系提供者
    local abominationsMightDK = Provider("DEATHKNIGHT", { 1, 4 }, RBC.IsTank, IsDeathKnightRole, { 53138 }, { 53138 })
    local trueshotAuraHunter  = Provider("HUNTER", { 2 }, nil, RBC.IsCaster, { 19506 }, { 19506 })
    local unleashedRageShaman = Provider("SHAMAN", { 2 }, RBC.IsMelee, nil, { 30809 }, { 30809 })
    local impIcyTalonsDK      = Provider("DEATHKNIGHT", { 2 }, nil, IsDeathKnightRole, { 55610 }, { 55610 })
    local impWindfuryShaman   = Provider("SHAMAN", { 2 }, RBC.IsMelee, nil, { 29193 })
    local rampageWarrior      = Provider("WARRIOR", { 2 }, nil, RBC.IsMelee, { 29801 }, { 29801 })
    local leaderOfPackDruid   = Provider("DRUID", { 2 }, IsFeral, nil, { 17007 }, { 17007, 24932 })
    local bloodFrenzyWarrior  = Provider("WARRIOR", { 1 }, nil, RBC.IsMelee, { 29859 })
    local savageCombatRogue   = Provider("ROGUE", { 2 }, nil, RBC.IsMelee, { 58413 })
    local traumaWarrior       = Provider("WARRIOR", { 1 }, nil, RBC.IsMelee, { 46855 })
    local mangleDruid         = Provider("DRUID", { 2 }, IsFeral, nil, { 33917 })

    -- 法系提供者
    local demonicPactWarlock  = Provider("WARLOCK", { 2 }, nil, RBC.IsCaster, { 47240 }, { 47240 })
    local totemOfWrathShaman  = Provider("SHAMAN", { 1 }, RBC.IsCaster, nil, { 30706 }, { 57722, 57721 })
    local moonkinDruid        = Provider("DRUID", { 1 }, RBC.IsCaster, nil, { 24858 }, { 24858, 24907 })
    local elementalOathShaman = Provider("SHAMAN", { 1 }, RBC.IsCaster, nil, { 51470 }, { 51470 })
    local impFaerieFireDruid  = Provider("DRUID", { 1 }, RBC.IsCaster, nil, { 33602 })
    local miseryPriest        = Provider("PRIEST", { 3 }, RBC.IsCaster, nil, { 33193 })
    local earthAndMoonDruid   = Provider("DRUID", { 1 }, RBC.IsCaster, nil, { 48511 })
    local ebonPlagueDK        = Provider("DEATHKNIGHT", { 3 }, nil, IsDeathKnightRole, { 51161 })
    local cryptFeverDK        = Provider("DEATHKNIGHT", { 3 }, nil, IsDeathKnightRole, { 49632 })
    local spellCritMage       = Provider("MAGE", { 1, 2, 3 }, RBC.IsCaster, nil, { 12873, 28593 })
    local impShadowBoltLock   = Provider("WARLOCK", { 1, 2, 3 }, RBC.IsCaster, nil, { 17803 })

    -- 全系提供者
    local sanctifiedRetPala   = Provider("PALADIN", { 3, 4 }, RBC.IsMelee, nil, { 31869 }, { 31869 })
    local ferociousInspHunter = Provider("HUNTER", { 1 }, nil, RBC.IsCaster, { 34460 }, { 34460 })
    local arcaneEmpMage       = Provider("MAGE", { 1 }, nil, RBC.IsCaster, { 31583 }, { 31583 })
    local swiftRetPala        = Provider("PALADIN", { 3, 4 }, RBC.IsMelee, nil, { 53379 }, { 53379 })
    local impMoonkinDruid     = Provider("DRUID", { 1 }, RBC.IsCaster, nil, { 48396 }, { 48396 })
    local heartCrusaderPala   = Provider("PALADIN", { 3, 4 }, RBC.IsMelee, nil, { 20337 })
    local masterPoisonerRogue = Provider("ROGUE", { 1 }, nil, RBC.IsMelee, { 58410 })

    -- 辅助与减伤提供者
    local judgementsWisePala  = Provider("PALADIN", { 3, 4 }, RBC.IsMelee, nil, { 31878 })
    local vampiricTouchPriest = Provider("PRIEST", { 3 }, RBC.IsCaster, nil, { 34914 })
    local huntingPartyHunter  = Provider("HUNTER", { 3 }, nil, RBC.IsCaster, { 53292 })
    local impSoulLeechLock    = Provider("WARLOCK", { 3 }, nil, RBC.IsCaster, { 54118 })
    local enduringWinterMage  = Provider("MAGE", { 3 }, nil, RBC.IsCaster, { 44561 })

    local sanctuaryPaladin    = Provider("PALADIN", { 2 }, IsPaladinTank, nil, { 20911 })
    local renewedHopePriest   = Provider("PRIEST", { 1 }, nil, IsPriestHealer, { 57472 })

    local judgementsJustPala  = Provider("PALADIN", { 2 }, IsPaladinTank, nil, { 53696 })
    local infectedWoundsDruid = Provider("DRUID", { 2 }, IsFeral, nil, { 48485 })
    local vindicationPala     = Provider("PALADIN", { 3, 4 }, RBC.IsMelee, nil, { 26016 })

    -- 任意专精即可提供
    local anyDK      = Provider("DEATHKNIGHT")
    local anyDruid   = Provider("DRUID")
    local anyMage    = Provider("MAGE")
    local anyPaladin = Provider("PALADIN")
    local anyPriest  = Provider("PRIEST")
    local anyRogue   = Provider("ROGUE")
    local anyShaman  = Provider("SHAMAN")
    local anyWarlock = Provider("WARLOCK")
    local anyWarrior = Provider("WARRIOR")

    local isAlliance = UnitFactionGroup("player") == "Alliance"
    local lustSpellID = isAlliance and 32182 or 2825
    local lustName = isAlliance and "英勇/嗜血" or "嗜血/英勇"

    -- 核心团队增益分组（物理 + 法系 + 全系 + 核心辅助）
    RBC.CORE_GROUPS = {
        {
            key = "physical",
            title = "物理增伤",
            color = { 1.0, 0.58, 0.22 },
            col = 1,
            rowGroup = 1,
            entries = {
                {
                    id = "ap_10",
                    spellID = 53138,
                    text = "10%攻强",
                    desc = "使团队成员的近战与远程攻击强度提高10%（双光环DKT可同时提供攻强与近战急速）。",
                    source = JoinSources(ClassSource("DEATHKNIGHT", "血DK"), ClassSource("SHAMAN", "增强萨"), ClassSource("HUNTER", "射击猎")),
                    providers = { abominationsMightDK, unleashedRageShaman, trueshotAuraHunter },
                },
                {
                    id = "melee_haste_20",
                    spellID = 55610,
                    text = "20%近战急速",
                    desc = "使团队成员的近战攻击速度提高20%（基础风怒仅16%，需点满强化风怒图腾或强化冰冷之爪）。",
                    source = JoinSources(ClassSource("DEATHKNIGHT", "冰DK"), ClassSource("SHAMAN", "增强萨")),
                    providers = { impIcyTalonsDK, impWindfuryShaman },
                },
                {
                    id = "major_armor_20",
                    spellID = 47467,
                    text = "20%大破甲",
                    desc = "使目标护甲降低20%（战士破甲攻击或盗贼破甲）。",
                    source = JoinSources(ClassSource("WARRIOR", "战士"), ClassSource("ROGUE", "盗贼")),
                    providers = { anyWarrior, anyRogue },
                },
                {
                    id = "str_agi",
                    spellID = 57623,
                    text = "力量敏捷",
                    desc = "提高全团力量与敏捷属性（寒冬号角 / 大地之力图腾）。",
                    source = JoinSources(ClassSource("DEATHKNIGHT", "死亡骑士"), ClassSource("SHAMAN", "萨满")),
                    providers = { anyDK, anyShaman },
                },
                {
                    id = "phys_crit_5",
                    spellID = 29801,
                    text = "5%物理暴击",
                    desc = "使团队成员的近战与远程暴击几率提高5%。",
                    source = JoinSources(ClassSource("WARRIOR", "狂暴战"), ClassSource("DRUID", "野德")),
                    providers = { rampageWarrior, leaderOfPackDruid },
                },
                {
                    id = "phys_vuln_4",
                    spellID = 29859,
                    text = "4%物理易伤",
                    desc = "使目标受到的所有物理伤害提高4%。",
                    source = JoinSources(ClassSource("WARRIOR", "武器战"), ClassSource("ROGUE", "战斗贼")),
                    providers = { bloodFrenzyWarrior, savageCombatRogue },
                },
                {
                    id = "bleed_30",
                    spellID = 46856,
                    text = "30%流血易伤",
                    desc = "使目标受到的流血效果伤害提高30%。",
                    source = JoinSources(ClassSource("WARRIOR", "武器战"), ClassSource("DRUID", "野德")),
                    providers = { traumaWarrior, mangleDruid },
                },
            },
        },
        {
            key = "caster",
            title = "法系增伤",
            color = { 0.35, 0.75, 1.0 },
            col = 2,
            rowGroup = 1,
            entries = {
                {
                    id = "spell_power",
                    spellID = 47240,
                    text = "法术强度",
                    desc = "大幅提高全团法术强度（恶魔术恶魔契约按自身法强10%加成，元素萨天怒图腾提供280法强）。",
                    source = JoinSources(ClassSource("WARLOCK", "恶魔术"), ClassSource("SHAMAN", "元素萨")),
                    providers = { demonicPactWarlock, totemOfWrathShaman },
                },
                {
                    id = "spell_crit_5",
                    spellID = 24907,
                    text = "5%法术暴击",
                    desc = "使团队成员的法术暴击几率提高5%。",
                    source = JoinSources(ClassSource("DRUID", "鸟德"), ClassSource("SHAMAN", "元素萨")),
                    providers = { moonkinDruid, elementalOathShaman },
                },
                {
                    id = "spell_haste_5",
                    spellID = 3738,
                    text = "5%法术急速",
                    desc = "空气之怒图腾使全团法术急速提高5%（萨满独有，不可替代）。",
                    source = ClassSource("SHAMAN", "萨满"),
                    providers = { anyShaman },
                },
                {
                    id = "spell_hit_3",
                    spellID = 33198,
                    text = "3%法术命中",
                    desc = "使全团对目标的法术命中几率提高3%（强化精灵之火 / 悲惨）。",
                    source = JoinSources(ClassSource("DRUID", "鸟德"), ClassSource("PRIEST", "暗牧")),
                    providers = { impFaerieFireDruid, miseryPriest },
                },
                {
                    id = "spell_crit_debuff_5",
                    spellID = 22959,
                    text = "5%法术易暴",
                    desc = "使目标被法术暴击的几率提高5%（强化灼烧 / 深冬之寒 / 强化暗影箭）。",
                    source = JoinSources(ClassSource("MAGE", "法师"), ClassSource("WARLOCK", "术士")),
                    providers = { spellCritMage, impShadowBoltLock },
                },
                {
                    id = "spell_vuln_13",
                    spellID = 60433,
                    text = "13%法术易伤",
                    desc = "使目标受到的所有法术伤害提高13%（大地与月亮 / 黑色热疫 / 元素诅咒）。",
                    source = JoinSources(ClassSource("DRUID", "鸟德"), ClassSource("DEATHKNIGHT", "邪DK"), ClassSource("WARLOCK", "术士")),
                    providers = { earthAndMoonDruid, ebonPlagueDK, anyWarlock },
                },
                {
                    id = "disease_30",
                    spellID = 49632,
                    text = "30%疾病易伤",
                    desc = "使目标受到的疾病伤害提高30%（邪DK墓穴热疫）。",
                    source = ClassSource("DEATHKNIGHT", "邪DK"),
                    providers = { cryptFeverDK },
                },
            },
        },
        {
            key = "universal",
            title = "全系增伤",
            color = { 0.42, 0.96, 0.45 },
            col = 1,
            rowGroup = 2,
            entries = {
                {
                    id = "dmg_3",
                    spellID = 31869,
                    text = "3%伤害",
                    desc = "使团队成员造成的所有伤害提高3%。",
                    source = JoinSources(ClassSource("PALADIN", "惩戒骑"), ClassSource("HUNTER", "兽王猎"), ClassSource("MAGE", "奥法")),
                    providers = { sanctifiedRetPala, ferociousInspHunter, arcaneEmpMage },
                },
                {
                    id = "haste_3",
                    spellID = 53379,
                    text = "3%急速",
                    desc = "使团队成员的物理与法术急速提高3%。",
                    source = JoinSources(ClassSource("PALADIN", "惩戒骑"), ClassSource("DRUID", "鸟德")),
                    providers = { swiftRetPala, impMoonkinDruid },
                },
                {
                    id = "crit_debuff_3",
                    spellID = 20337,
                    text = "3%全易暴",
                    desc = "使目标受到的所有物理与法术暴击几率提高3%。",
                    source = JoinSources(ClassSource("PALADIN", "惩戒骑"), ClassSource("SHAMAN", "元素萨"), ClassSource("ROGUE", "刺杀贼")),
                    providers = { heartCrusaderPala, totemOfWrathShaman, masterPoisonerRogue },
                },
            },
        },
        {
            key = "utility",
            title = "核心辅助",
            color = { 0.95, 0.78, 0.28 },
            col = 2,
            rowGroup = 2,
            entries = {
                {
                    id = "bloodlust",
                    spellID = lustSpellID,
                    text = lustName,
                    desc = "全团30%急速爆发，持续40秒（萨满核心团队爆发）。",
                    source = ClassSource("SHAMAN", "萨满"),
                    providers = { anyShaman },
                },
                {
                    id = "replenishment",
                    spellID = 57669,
                    text = "回蓝补给",
                    desc = "持续为最多10名团员每秒恢复0.25%最大法力值。",
                    source = JoinSources(ClassSource("PALADIN", "惩戒骑"), ClassSource("PRIEST", "暗牧"), ClassSource("HUNTER", "生存猎"), ClassSource("WARLOCK", "毁灭术"), ClassSource("MAGE", "冰法")),
                    providers = { judgementsWisePala, vampiricTouchPriest, huntingPartyHunter, impSoulLeechLock, enduringWinterMage },
                },
                {
                    id = "dmg_reduce_3",
                    spellID = 25899,
                    text = "3%全减伤",
                    desc = "使全团受到的所有伤害降低3%（防骑庇护祝福 / 戒律牧新生希望）。",
                    source = JoinSources(ClassSource("PALADIN", "防骑"), ClassSource("PRIEST", "戒律牧")),
                    providers = { sanctuaryPaladin, renewedHopePriest },
                },
            },
        },
    }

    -- 常规与防御增益（可一键展开/折叠）
    RBC.BASIC_GROUPS = {
        {
            key = "basic_buffs",
            title = "常规基础",
            color = { 0.72, 0.86, 1.0 },
            col = 1,
            rowGroup = 3,
            entries = {
                {
                    id = "kings",
                    spellID = 25898,
                    text = "10%全属性",
                    desc = "王者祝福：使所有属性提高10%（圣骑士）。",
                    source = ClassSource("PALADIN", "圣骑士"),
                    providers = { anyPaladin },
                },
                {
                    id = "motw",
                    spellID = 48470,
                    text = "野性爪子",
                    desc = "提高全团护甲、全属性与全抗性（德鲁伊）。",
                    source = ClassSource("DRUID", "德鲁伊"),
                    providers = { anyDruid },
                },
                {
                    id = "stamina",
                    spellID = 48162,
                    text = "耐力/精神",
                    desc = "真言术：韧与神圣之灵，大幅提升生命上限与精神（牧师）。",
                    source = ClassSource("PRIEST", "牧师"),
                    providers = { anyPriest },
                },
                {
                    id = "intellect",
                    spellID = 43002,
                    text = "奥术智力",
                    desc = "提高法系智力与法力上限，且可提供法餐桌子（法师）。",
                    source = ClassSource("MAGE", "法师"),
                    providers = { anyMage },
                },
            },
        },
        {
            key = "defense_debuffs",
            title = "破甲/减伤/功能",
            color = { 0.85, 0.65, 1.0 },
            col = 2,
            rowGroup = 3,
            entries = {
                {
                    id = "minor_armor_5",
                    spellID = 770,
                    text = "5%小破甲",
                    desc = "精灵之火 / 虚弱诅咒，可与20%大破甲叠加。",
                    source = JoinSources(ClassSource("DRUID", "德鲁伊"), ClassSource("WARLOCK", "术士")),
                    providers = { anyDruid, anyWarlock },
                },
                {
                    id = "atk_speed_20",
                    spellID = 47502,
                    text = "-20%攻速",
                    desc = "降低首领近战攻击速度20%，显著减轻坦克压力（雷霆/冰触/正义审判/感染伤口）。",
                    source = JoinSources(ClassSource("WARRIOR", "战士"), ClassSource("DEATHKNIGHT", "DK"), ClassSource("PALADIN", "防骑"), ClassSource("DRUID", "野德")),
                    providers = { anyWarrior, anyDK, judgementsJustPala, infectedWoundsDruid },
                },
                {
                    id = "atk_power_down",
                    spellID = 47437,
                    text = "降低BOSS攻强",
                    desc = "降低首领攻击强度（挫志怒吼 / 挫志咆哮 / 虚弱诅咒 / 辩护）。",
                    source = JoinSources(ClassSource("WARRIOR", "战士"), ClassSource("DRUID", "德鲁伊"), ClassSource("WARLOCK", "术士"), ClassSource("PALADIN", "惩戒骑")),
                    providers = { anyWarrior, anyDruid, anyWarlock, vindicationPala },
                },
                {
                    id = "brez_innervate",
                    spellID = 48477,
                    text = "战复/激活",
                    desc = "战斗中复活队友及为治疗提供激活回蓝（德鲁伊）。",
                    source = ClassSource("DRUID", "德鲁伊"),
                    providers = { anyDruid },
                },
            },
        },
    }
end
