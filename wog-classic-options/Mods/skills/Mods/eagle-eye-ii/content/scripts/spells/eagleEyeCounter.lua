-- WoG option 202, Eagle Eye II (script48.erm, BG0 trigger and FU7017). Patch over core:timed.
-- A beneficial spell cast by a hero is countered with a chance of 10/20/30% (Eagle Eye mastery
-- of the enemy hero), plus 5/10/15% for Bird of Perception, Stoic Watchman and Emblem of
-- Cognizance and another 30% when all three are worn. The whole cast is countered.
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

-- script48: spells 27-33, 41, 43, 44, 46, 48, 49, 51, 53, 58 (Cure, 37, is not a timed spell)
local BENEFICIAL = {
	shield = true, airShield = true, fireShield = true,
	protectAir = true, protectFire = true, protectWater = true, protectEarth = true,
	bless = true, bloodlust = true, precision = true, stoneSkin = true, prayer = true,
	mirth = true, fortune = true, haste = true, counterstrike = true,
}

local function localKey(key)
	return (string.gsub(key, "^core:", ""))
end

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

-- Highest counter chance of a hero on the other side, read from the marker bonuses its units inherit.
function Script:counterChance(battle, casterSide)
	local best = 0
	for _, unit in ipairs(battle:getUnitsIf(function(u) return u:getSide() ~= casterSide and u:isAlive() end)) do
		local chance = marker(unit, "wogEagleEye.chance")
		if chance > 0 then
			local bird = marker(unit, "wogEagleEye.bird")
			local watchman = marker(unit, "wogEagleEye.watchman")
			local emblem = marker(unit, "wogEagleEye.emblem")
			chance = chance + bird + watchman + emblem
			if bird > 0 and watchman > 0 and emblem > 0 then
				chance = chance + 30
			end
			best = math.max(best, chance)
		end
	end
	return best
end

function Script:apply(mechanics, server, target)
	local spell = mechanics:getSpell()
	if mechanics:getHeroCaster() and BENEFICIAL[localKey(spell:getJsonKey())] then
		local battle = mechanics:getBattle()
		local chance = self:counterChance(battle, mechanics:getCasterSide())
		if chance > 0 and server:rngInt(0, 99) < chance then
			server:appendLog(battle, { steps = {
				{ raw = "Eagle Eye Spell Counter! " },
				{ textID = spell:getNameTextID() },
				{ raw = " has no effect." },
			} })
			return
		end
	end
	return Base.apply(self, mechanics, server, target)
end

return Script
