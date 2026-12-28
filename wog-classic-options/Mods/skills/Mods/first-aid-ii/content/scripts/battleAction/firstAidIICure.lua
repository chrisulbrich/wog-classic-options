-- WoG option 190, First Aid II (script64.erm), healing part. Patch over core:healAction.
-- Each heal of a First Aid Tent also casts Cure on the healed stack, at the mastery of the
-- hero's First Aid skill (Expert: Mass Cure). The skill gives the tents CREATURE_SPELL_POWER
-- 100, so the spell power equals the number of tents, as in WoG.
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

local MASTERY = "wogFirstAidII.mastery"

local function mastery(unit)
	local list = unit:getBonuses({ type = "NONE", sourceType = ENUM.BonusSource.secondarySkill })
	local value = 0
	for i = 1, list:size() do
		local bonus = list:getBonus(i)
		if bonus:getStacking() == MASTERY then
			value = math.max(value, bonus:getVal())
		end
	end
	return value
end

function Script:apply(env, battle, action)
	local unit = action.actor
	local level = mastery(unit)
	local healed = nil
	if level > 0 and unit:hasBonuses({ type = "SIEGE_WEAPON" }) then
		-- the heal changes who is most wounded, so the target is taken before it
		local spell = self:getTriggerSpell(action.bonuses)
		if #action.target > 0 then
			healed = self:getDestinationUnit(battle, action.target[1])
		elseif spell then
			healed = self:findMostWounded(battle, unit, spell)
		end
	end

	Base.apply(self, env, battle, action)

	if healed and healed:isAlive() and unit:isAlive() then
		local cure = LIBRARY:getSpellByName("core:cure")
		env:castSpell(unit, cure, ENUM.SpellMode.spellLikeAttack, level, { { unit = healed, hex = healed:getPosition() } })
	end
end

return Script
