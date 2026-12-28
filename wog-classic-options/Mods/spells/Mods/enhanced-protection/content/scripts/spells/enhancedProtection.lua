-- WoG option 61, Enhanced Protection from the Elements (script61.erm, v2.11).
-- Patch over core:timed. A unit under Protection from Air/Fire/Water/Earth may resist the
-- non-damage spells of the same school: 20% if the protection was cast without the school
-- skill, 33% at Basic, 50% at Advanced or Expert.
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

-- spell -> protection spell of its school (script61, FU1874)
local GUARDED_BY = {
	curse = "protectFire", misfortune = "protectFire", berserk = "protectFire", blind = "protectFire",
	weakness = "protectWater", forgetfulness = "protectWater",
	disruptingRay = "protectAir", hypnotize = "protectAir",
	sorrow = "protectEarth", slow = "protectEarth",
}

local PROTECTIONS = { protectAir = true, protectFire = true, protectWater = true, protectEarth = true }

-- resist chance in percent by mastery level of the protection spell (script61, MR2 trigger)
local CHANCE = { [0] = 20, [1] = 33, [2] = 50, [3] = 50 }

local function localKey(key)
	return (string.gsub(key, "^core:", ""))
end

-- Bonuses do not tell the mastery level they were cast at, and SPELL_DAMAGE_REDUCTION takes no
-- addInfo. So a protection spell also gets a hidden marker bonus that carries its level in the
-- stacking key. It has the spell as source, so it expires and is dispelled together with it.
local MARKER = "wogEnhancedProtection:"

function Script:convertBonuses(mechanics)
	local converted = Base.convertBonuses(self, mechanics)
	if not PROTECTIONS[localKey(mechanics:getSpell():getJsonKey())] then
		return converted
	end
	local marker = nil
	for _, nb in pairs(converted) do
		if nb.type == "SPELL_DAMAGE_REDUCTION" then
			marker = self:deepCopyBonus(nb)
		end
	end
	if marker then
		marker.type = "NONE"
		marker.subtype = nil
		marker.val = 1
		marker.hidden = true
		marker.stacking = MARKER .. mechanics:getEffectLevel()
		converted.wogEnhancedProtectionMarker = marker
	end
	return converted
end

-- Mastery level of the given protection spell active on the unit, or nil if it has none.
function Script:protectionLevel(unit, protection)
	local markers = unit:getBonuses({ type = "NONE", sourceType = ENUM.BonusSource.spellEffect })
	for i = 1, markers:size() do
		local bonus = markers:getBonus(i)
		local level = string.match(bonus:getStacking(), "^" .. MARKER .. "(%d)$")
		if level and localKey(bonus:getSourceID()) == protection then
			return tonumber(level)
		end
	end
	-- protection without marker (should not happen): judge by its strength, 30% or 50%
	local bonuses = unit:getBonuses({ type = "SPELL_DAMAGE_REDUCTION", sourceType = ENUM.BonusSource.spellEffect })
	for i = 1, bonuses:size() do
		local bonus = bonuses:getBonus(i)
		if localKey(bonus:getSourceID()) == protection then
			return bonus:getVal() >= 50 and 2 or 1
		end
	end
	return nil
end

-- WoG only protects against a spell cast at one target by a hero: mass versions (Expert)
-- and spells that come with a creature's attack are not resisted.
function Script:isGuardedCast(mechanics, spellKey)
	if not GUARDED_BY[spellKey] or not mechanics:getHeroCaster() or mechanics:isMassive() then
		return false
	end
	-- Expert Berserk hits an area; WoG treats it like a mass spell
	return not (spellKey == "berserk" and mechanics:getRangeLevel() >= 3)
end

-- Same effect and sound as the client shows for ordinary magic resistance; the spell's own
-- animation was already sent before the effects are applied, so this plays after it.
local RESIST_ANIMATION = "SP09_"
local RESIST_SOUND = "MAGICRES"

function Script:logResisted(server, battle, unit, spell)
	server:showBattleAnimation(battle, { { unit = unit, hex = unit:getPosition() } }, RESIST_ANIMATION, RESIST_SOUND, 1)
	server:appendLog(battle, { steps = {
		{ raw = "The " },
		{ textID = unit:getCreature():getNameTextID(unit:getCount()) },
		{ raw = " resist " },
		{ textID = spell:getNameTextID() },
		{ raw = " (Enhanced Protection)." },
	} })
end

function Script:apply(mechanics, server, target)
	local spell = mechanics:getSpell()
	local spellKey = localKey(spell:getJsonKey())
	if not self:isGuardedCast(mechanics, spellKey) then
		return Base.apply(self, mechanics, server, target)
	end

	local battle = mechanics:getBattle()
	local remaining = {}
	for _, dest in ipairs(target) do
		local unit = dest.unit
		local level = unit and self:protectionLevel(unit, GUARDED_BY[spellKey])
		if level and server:rngInt(0, 99) < CHANCE[math.min(level, 3)] then
			self:logResisted(server, battle, unit, spell)
		else
			table.insert(remaining, dest)
		end
	end
	return Base.apply(self, mechanics, server, remaining)
end

return Script
