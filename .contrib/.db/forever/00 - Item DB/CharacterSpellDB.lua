-- Spells which class quests teach. They're character unlocks rather than profession recipes, so the Character
-- Unlocks setting decides whether they're tracked (e.g. to hide other classes' spells in Account Mode).
-- Like is() in standard/00 - Item DB/CharacterItemDB.lua: the Parser merges each entry onto the recipe with that ID,
-- which then becomes a Character Unlock Spell.
-- Riding skills and the rogue's Poisons stay recipes, since they belong to a skill line of their own.

local Spells = RecipeDB;
local is = function(spellID, classID)
	Spells[spellID] = {
		spellID = spellID,
		type = "characterUnlockSpellID",
		classes = { classID },
	};
end

-- Druid
is(1066, DRUID);		-- Aquatic Form
is(8946, DRUID);		-- Cure Poison
is(6795, DRUID);		-- Growl

-- Hunter
is(883, HUNTER);		-- Call Pet
is(2641, HUNTER);		-- Dismiss Pet
is(6991, HUNTER);		-- Feed Pet
is(982, HUNTER);		-- Revive Pet
is(1515, HUNTER);		-- Tame Beast

-- Mage
is(10140, MAGE);		-- Conjure Water (Rank 7)

-- Paladin
is(7328, PALADIN);		-- Redemption (Rank 1)
is(5502, PALADIN);		-- Sense Undead

-- Priest
is(1277455, PRIEST);	-- Confounding Flash
is(1277462, PRIEST);	-- Contingency Plan
is(13908, PRIEST);		-- Desperate Prayer (Rank 1)
is(1277370, PRIEST);	-- Divine Grace
is(2651, PRIEST);		-- Elune's Grace (Rank 1)
is(6346, PRIEST);		-- Fear Ward
is(13896, PRIEST);		-- Feedback (Rank 1)
is(10797, PRIEST);		-- Starshards (Rank 1)

-- Shaman
is(5394, SHAMAN);		-- Healing Stream Totem
is(3599, SHAMAN);		-- Searing Totem
is(8071, SHAMAN);		-- Stoneskin Totem

-- Warlock
is(1122, WARLOCK);		-- Inferno
is(691, WARLOCK);		-- Summon Felhunter
is(688, WARLOCK);		-- Summon Imp
is(713, WARLOCK);		-- Summon Incubus
is(712, WARLOCK);		-- Summon Succubus
is(697, WARLOCK);		-- Summon Voidwalker

-- Warrior
is(2458, WARRIOR);		-- Berserker Stance
is(71, WARRIOR);		-- Defensive Stance
is(20252, WARRIOR);		-- Intercept (Rank 1)
is(7386, WARRIOR);		-- Sunder Armor
is(355, WARRIOR);		-- Taunt
