DECOR = createHeader({
	readable = "Decor",
	icon = [[~_.asset("Interface_Decor")]],
	OnTooltip = [[~function(t, tooltipInfo) local f = _.OnTooltipForDecorStorage; if f then f(t, tooltipInfo); end end]],
	text = {
		en = [[~CATALOG_SHOP_TYPE_DECOR]],
	},
});
