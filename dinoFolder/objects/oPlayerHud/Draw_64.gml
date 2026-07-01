if instance_exists(oPlayer) {
	draw_sprite_ext(KillBarFill, 1, 16, 16, 
	max(0, TotalKills/TotalKillsNeeded), 1, 0, c_white, 1)
	draw_sprite(KillBar, 1, 16, 16)
	
	if oPlayer.player = players.oRaptor ||
	oPlayer.player = players.oRaptor2 ||
	oPlayer.player = players.oRaptor3 {
		draw_sprite(Hud_Dash, 1, 16, 650)
		draw_sprite_ext(Hud_Cooldown, 1, 16, 650, 
		max(0, oPlayer.DashCooldown/oPlayer.DashCooldownMax), 1, 0, c_white, 1)
	}
	if oPlayer.player = players.oSpino ||
	oPlayer.player = players.oSpino2 ||
	oPlayer.player = players.oSpino3 {
		draw_sprite(Hud_Stomp, 1, 16, 650)
		draw_sprite_ext(Hud_Cooldown, 1, 16, 650, 
		max(0, oPlayer.StompCooldown/oPlayer.StompCooldownMax), 1, 0, c_white, 1)
	}
}