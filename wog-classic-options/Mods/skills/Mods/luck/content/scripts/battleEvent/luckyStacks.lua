-- WoG option 206, Luck (script48.erm, FU7008-FU7011). Each army stack of a hero with Luck has
-- a 10/20/30% chance (by mastery) to get +2 Attack, +2 Defense and Fortune for the battle; at
-- most 1/2/3 stacks, checked from a random army slot on.
-- Every unit of the hero carries this script; the one with the lowest id acts for its side.
local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

local ARMY_SLOTS = 7
local FORTUNE_DURATION = 100
local FORTUNE_ANIMATION = "C09SPA0"
local FORTUNE_SOUND = "FORTUNE"

local function marker(unit, key)
	local list = unit:getBonuses({ type = "NONE" })
	local value = 0
	for i = 1, list:size() do
		local bonus = list:getBonus(i)
		if bonus:getStacking() == key then
			value = math.max(value, bonus:getVal())
		end
	end
	return value
end

local function isArmyStack(unit)
	local slot = unit:getSlot()
	return unit:isAlive() and not unit:isAddedInBattle() and slot >= 0 and slot < ARMY_SLOTS
		and not unit:hasBonuses({ type = "SIEGE_WEAPON" })
end

function Script:boost(server, battle, unit)
	for _, skill in ipairs({ "attack", "defence" }) do
		server:addUnitBonus(battle, unit, {
			type = "PRIMARY_SKILL", subtype = skill, val = 2, duration = ENUM.BonusDuration.oneBattle,
			sourceType = ENUM.BonusSource.secondarySkill, sourceID = "core:luck", stacking = "wogLuck." .. skill,
		}, false)
	end
	server:applySpellEffects(battle, unit, LIBRARY:getSpellByName("core:fortune"), { unit }, 1, FORTUNE_DURATION, true)
	server:showBattleAnimation(battle, { { unit = unit, hex = unit:getPosition() } }, FORTUNE_ANIMATION, FORTUNE_SOUND, 1)
	server:appendLog(battle, { steps = {
		{ raw = "Luck: the " },
		{ textID = unit:getCreature():getNameTextID(unit:getCount()) },
		{ raw = " gain +2 Attack, +2 Defense and Fortune." },
	} })
end

function Script:onBattleStart(server, battle, unit)
	local mastery = marker(unit, "wogLuck.mastery")
	if mastery <= 0 or not unit:isAlive() then
		return
	end
	local side = unit:getSide()
	local bySlot = {}
	for _, other in ipairs(battle:getUnitsIf(function(o)
		return o:getSide() == side and o:isAlive() and not o:isAddedInBattle() and marker(o, "wogLuck.mastery") > 0
	end)) do
		if other:unitID() < unit:unitID() then
			return
		end
		if isArmyStack(other) then
			bySlot[other:getSlot()] = other
		end
	end

	local chance = 10 * mastery
	local lucky = 0
	local start = server:rngInt(0, ARMY_SLOTS - 1)
	for step = 0, ARMY_SLOTS - 1 do
		local stack = bySlot[(start + step) % ARMY_SLOTS]
		if stack and lucky < mastery and server:rngInt(0, 99) < chance then
			lucky = lucky + 1
			self:boost(server, battle, stack)
		end
	end
end

return Script
