-- WoG option 33, Living Scrolls (script33.erm). From the second round on, each equipped spell
-- scroll of the attacking hero gives a 20% chance per round that one of the scrolls casts its
-- spell by itself: at the lowest mastery, with the hero's spell power, on a random valid target
-- (enemies for harmful spells, own troops for beneficial ones). Only when the defender has no
-- hero, as in WoG. Every unit of the hero carries this script; the one with the lowest id acts.
local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

local CHANCE_PER_SCROLL = 20
local ATTACKER, DEFENDER = 0, 1
local MODE = ENUM.SpellMode.spellLikeAttack
local DURATION_KEY = "wogLivingScrolls.duration"

-- Not living in WoG: adventure spells, summoning, Death Ripple, Destroy Undead, Armageddon,
-- Dispel, Resurrection, Animate Dead, Sacrifice, Clone. Also left out here: spells aimed at a
-- hex rather than a stack (Quicksand, Land Mine, Force Field, Fire Wall, Earthquake, Remove
-- Obstacle, Frost Ring, Teleport), whose target search in WoG has no VCMI counterpart.
local EXCLUDED = {
	summonBoat = true, scuttleBoat = true, visions = true, viewEarth = true, disguise = true,
	viewAir = true, fly = true, waterWalk = true, dimensionDoor = true, townPortal = true,
	quicksand = true, landMine = true, forceField = true, fireWall = true, earthquake = true,
	frostRing = true, deathRipple = true, destroyUndead = true, armageddon = true, dispel = true,
	resurrection = true, animateDead = true, sacrifice = true, teleport = true,
	removeObstacle = true, clone = true, fireElemental = true, earthElemental = true,
	waterElemental = true, airElemental = true,
}

local function localKey(key)
	return (string.gsub(key, "^core:", ""))
end

-- Spells of the equipped scrolls, one entry per scroll.
local function scrollSpells(unit)
	local spells = {}
	local list = unit:getBonuses({ type = "SPELL", sourceType = ENUM.BonusSource.artifactInstance })
	for i = 1, list:size() do
		local bonus = list:getBonus(i)
		if string.find(bonus:getSourceID(), "spellScroll", 1, true) then
			local spell = LIBRARY:getSpellByName(bonus:getSubtype())
			if spell and spell:isCombat() and not EXCLUDED[localKey(spell:getJsonKey())] then
				table.insert(spells, spell)
			end
		end
	end
	return spells
end

local function isWounded(unit)
	return unit:getFirstHPleft() < unit:getMaxHealth()
end

function Script:validTargets(battle, caster, spell)
	local ownSide = caster:getSide()
	local wantOwn = spell:isPositive()
	return battle:getUnitsIf(function(u)
		if not u:isValidTarget(false) or u:hasBonuses({ type = "SIEGE_WEAPON" }) then
			return false
		end
		if (u:getSide() == ownSide) ~= wantOwn then
			return false
		end
		-- WoG casts Cure only on a stack that needs it
		if localKey(spell:getJsonKey()) == "cure" and not isWounded(u) then
			return false
		end
		return battle:isReceptive(caster, spell, MODE, u)
	end)
end

function Script:cast(server, battle, caster, spell, target, power)
	-- the duration of timed spells comes from the caster's enchant power: the hero's power + 1
	-- as in WoG, for this one cast only
	server:addUnitBonus(battle, caster, {
		type = "CREATURE_ENCHANT_POWER", val = power + 1, duration = ENUM.BonusDuration.oneBattle,
		sourceType = ENUM.BonusSource.artifact, sourceID = "core:spellScroll", stacking = DURATION_KEY, hidden = true,
	}, false)
	local value = power * spell:getBasePower() + spell:getLevelPower(0)
	server:appendLog(battle, { steps = {
		{ raw = "A Living Scroll casts " },
		{ textID = spell:getNameTextID() },
		{ raw = " on the " },
		{ textID = target:getCreature():getNameTextID(target:getCount()) },
		{ raw = "." },
	} })
	server:castSpell(battle, caster, spell, { target }, value)
	local added = caster:getBonuses({ type = "CREATURE_ENCHANT_POWER" }):filter(function(b)
		return b:getStacking() == DURATION_KEY
	end)
	if added:size() > 0 then
		server:removeUnitBonuses(battle, caster, added)
	end
end

function Script:onRoundStart(server, battle, unit)
	if not unit:isAlive() or unit:getSide() ~= ATTACKER or battle:hasHero(DEFENDER) then
		return
	end
	for _, other in ipairs(battle:getUnitsIf(function(o)
		return o:getSide() == ATTACKER and o:isAlive() and o:hasBonuses({ type = "SPELL", sourceType = ENUM.BonusSource.artifactInstance })
	end)) do
		if other:unitID() < unit:unitID() then
			return
		end
	end

	local spells = scrollSpells(unit)
	if #spells == 0 or server:rngInt(1, 100) > CHANCE_PER_SCROLL * #spells then
		return
	end
	local power = math.max(1, unit:getBonusesValue({ type = "PRIMARY_SKILL", subtype = "spellpower" }))

	-- a random scroll; if its spell has no valid target, the next one tries (WoG retries too)
	local first = server:rngInt(1, #spells)
	for step = 0, #spells - 1 do
		local spell = spells[(first + step - 1) % #spells + 1]
		local targets = self:validTargets(battle, unit, spell)
		if #targets > 0 then
			self:cast(server, battle, unit, spell, targets[server:rngInt(1, #targets)], power)
			return
		end
	end
end

return Script
