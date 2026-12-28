-- WoG option 201, Artillery (script48.erm, FU7000/FU7001). A hero with a Ballista fires once
-- at the enemy before the battle: (1-50 + hero level) damage, multiplied by 1 + Ammo Cart (1)
-- + Artillery mastery (1-3). Starting from a random army slot, the first enemy stack with at
-- least two creatures loses whole creatures for the damage, never the entire stack.
-- Every unit of the hero carries this script (the Ballista artifact grants it); the one with
-- the lowest id acts for its side.
local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

local ARMY_SLOTS = 7

-- Value of a hidden marker bonus (see artifacts.json and skills.json), 0 if absent.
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

function Script:onBattleStart(server, battle, unit)
	local heroLevel = marker(unit, "wogArtillery.heroLevel")
	if heroLevel <= 0 or not unit:isAlive() then
		return
	end
	local side = unit:getSide()
	for _, other in ipairs(battle:getUnitsIf(function(o)
		return o:getSide() == side and o:isAlive() and not o:isAddedInBattle() and marker(o, "wogArtillery.heroLevel") > 0
	end)) do
		if other:unitID() < unit:unitID() then
			return
		end
	end

	local multiplier = 1 + (marker(unit, "wogArtillery.ammoCart") > 0 and 1 or 0) + marker(unit, "wogArtillery.mastery")
	local damage = (server:rngInt(1, 50) + heroLevel) * multiplier

	local bySlot = {}
	for _, enemy in ipairs(battle:getUnitsIf(function(o) return o:getSide() ~= side and isArmyStack(o) end)) do
		bySlot[enemy:getSlot()] = enemy
	end
	local start = server:rngInt(0, ARMY_SLOTS - 1)
	for step = 0, ARMY_SLOTS - 1 do
		local target = bySlot[(start + step) % ARMY_SLOTS]
		if target and target:getCount() >= 2 then
			local kills = math.min(math.floor(damage / target:getMaxHealth()), target:getCount() - 1)
			if kills > 0 then
				local name = target:getCreature():getNameTextID(kills)
				server:damageUnit(battle, target, kills * target:getMaxHealth())
				server:appendLog(battle, { steps = {
					{ raw = "From a distance, the Ballista kills " .. kills .. " " },
					{ textID = name },
					{ raw = "!" },
				} })
			end
			return
		end
	end
end

return Script
