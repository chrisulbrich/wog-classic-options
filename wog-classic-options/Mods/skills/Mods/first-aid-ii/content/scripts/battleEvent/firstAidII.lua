-- WoG option 190, First Aid II (script64.erm, "First Aid Enhanced" by Tobyn), battle start part.
-- A hero with First Aid gets one extra First Aid Tent per hero level (two with the First Aid
-- specialty) for this battle; a hero without a tent gets that many tents summoned.
-- Every unit of the hero carries this script; the one with the lowest id acts for its side.
local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

local HERO_LEVEL = "wogFirstAidII.heroLevel"

-- Value of a hidden marker bonus of the First Aid skill (see skills.json), 0 if absent.
local function marker(unit, key)
	local list = unit:getBonuses({ type = "NONE", sourceType = ENUM.BonusSource.secondarySkill })
	local value = 0
	for i = 1, list:size() do
		local bonus = list:getBonus(i)
		if bonus:getStacking() == key then
			value = math.max(value, bonus:getVal())
		end
	end
	return value
end

-- The First Aid specialty adds a percentage to the First Aid heal power of the skill.
local function isSpecialist(unit)
	local list = unit:getBonuses({ type = "SPECIFIC_SPELL_POWER", sourceType = ENUM.BonusSource.heroSpecial })
	for i = 1, list:size() do
		if string.find(list:getBonus(i):getSubtype(), "firstAid", 1, true) then
			return true
		end
	end
	return false
end

local function isTent(unit)
	return unit:hasBonuses({ type = "HEALER" }) and unit:hasBonuses({ type = "SIEGE_WEAPON" })
end

function Script:onBattleStart(server, battle, unit)
	local level = marker(unit, HERO_LEVEL)
	if level <= 0 or not unit:isAlive() then
		return
	end
	local side = unit:getSide()
	local own = battle:getUnitsIf(function(other)
		return other:getSide() == side and other:isAlive() and not other:isAddedInBattle()
			and marker(other, HERO_LEVEL) > 0
	end)
	local tent = nil
	for _, other in ipairs(own) do
		if other:unitID() < unit:unitID() then
			return
		end
	end
	for _, other in ipairs(own) do
		if isTent(other) and (tent == nil or other:unitID() < tent:unitID()) then
			tent = other
		end
	end

	local extra = level * (isSpecialist(unit) and 2 or 1)
	if tent then
		server:healUnit(battle, tent, extra * tent:getMaxHealth(), ENUM.HealLevel.overheal, ENUM.HealPower.oneBattle)
	else
		local creature = LIBRARY:getCreatureByName("core:firstAidTent")
		local hex = battle:getAvailableHex(creature, side, nil)
		if not hex:isValid() then
			return
		end
		server:addUnit(battle, { count = extra, type = creature, side = side, position = hex, summoned = true })
		server:refreshBattleUnits(battle)
	end
	server:appendLog(battle, { steps = {
		{ raw = "First Aid II: " .. extra .. " additional First Aid Tents join the battle." },
	} })
end

return Script
