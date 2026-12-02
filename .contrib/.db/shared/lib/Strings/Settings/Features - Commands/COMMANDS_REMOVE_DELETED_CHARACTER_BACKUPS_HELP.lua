createLocalizationString({
	readable = "Allows permanently removing all deleted character backup data\n-- ATT removes and cleans out character-specific cached data which is stored by a character with the same Name-Realm as the logged-in character but a different character GUID. If you find yourself creating and deleting a lot of repeated characters, this will clean up those characters' data backups",
	constant = "COMMANDS_REMOVE_DELETED_CHARACTER_BACKUPS_HELP",
	export = true,
	text = {
		en = "Allows permanently removing all deleted character backup data\n-- ATT removes and cleans out character-specific cached data which is stored by a character with the same Name-Realm as the logged-in character but a different character GUID. If you find yourself creating and deleting a lot of repeated characters, this will clean up those characters' data backups",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可永久删除所有已删除角色的备份数据。\n\nATT 会移除并清理角色专属的缓存数据，这些数据由与当前登录角色同名同服、但角色 GUID 不同的角色保存。如果你经常反复创建并删除同名角色，此命令会清理这些角色的数据备份。",
		tw = "永久刪除所有已刪除角色的備份資料。\n\n如果舊角色和目前登入的角色同名、位於同一個伺服器，但角色 GUID 不同，ATT 會備份舊角色的快取資料。如果你經常刪除角色後又用相同名稱建立新角色，可以用這個指令清除累積的備份。",
	},
})
