-- Use the base Warforged label (ItemNameDescription 11428) for both loot sources.
-- The parent group already shows the difficulty.
WARFORGED = createHeader({
	readable = "Warforged",
	icon = 450907,
	text = {
		en = "Warforged",
		de = "Kriegsgeschmiedet",
		es = "Forjado por la guerra",
		mx = "Forjas de la guerra",
		-- #if MOP
		fr = "Forgé par la guerre",
		-- #else
		fr = "De guerre",
		-- #endif
		it = "Guerraforgiato",
		ko = "전쟁벼림",
		pt = "Forjado para a Guerra",
		ru = "Предмет закален в бою",
		cn = "战火",
		-- #if MOP
		tw = "戰爭鑄造",
		-- #else
		tw = "戰鑄",
		-- #endif
	},
});

--- Warlords dungeon loot needs the bonus ID. Siege of Orgrimmar uses distinct item IDs.
---@param t ATTObject|ATTObjectArray # Fields or groups to mark.
HEADER_WARFORGED = function(t)
	return n(WARFORGED, bubbleDown({bonusID = 4746 }, t))
end
