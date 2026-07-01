//Cooldowns
if player == players.oRaptor { 
	rSpeed = 2
	DashCooldownMax = 140
	DashDurationMax = 6
	DashSpeed = walk_spd * 2.5
}
if player == players.oRaptor2 { 
	rSpeed = 2
	DashCooldownMax = 110
	DashDurationMax = 6
	DashSpeed = walk_spd * 2.5
}
if player == players.oRaptor3 { 
	rSpeed = 2
	DashCooldownMax = 80
	DashDurationMax = 6
	DashSpeed = walk_spd * 2.5
}
if player == players.oSpino {
	sSpeed = 1
	damageStomp = damage * 1.5
	StompKnockbackTime = knockbackTime * 1.5
	StompCooldownMax = 180
	StompSpeed = walk_spd * 0
	StompDurationMax = 45
}
if player == players.oSpino2 {
	sSpeed = 1
	damageStomp = damage * 2
	StompKnockbackTime = knockbackTime * 1.5
	StompCooldownMax = 180
	StompSpeed = walk_spd * 0
	StompDurationMax = 45
}
if player == players.oSpino3 {
	sSpeed = 1
	damageStomp = damage * 2
	StompKnockbackTime = knockbackTime * 1.5
	StompCooldownMax = 120
	StompSpeed = walk_spd * 0
	StompDurationMax = 45
}

if raptor = true {
	player = players.oRaptor
}
if raptor2 = true {
	player = players.oRaptor2
}
if raptor3 = true {
	player = players.oRaptor3
}
if spino = true {
	player = players.oSpino
}
if spino2 = true {
	player = players.oSpino2
}
if spino3 = true {
	player = players.oSpino3
}

switch(player) {
	default:
	break;
	
	case players.oSpino:
		Player_Spino();
	break;
	
	case players.oSpino2:
		Player_Spino2();
	break;
	
	case players.oSpino3:
		Player_Spino3();
	break;

	case players.oRaptor:
		Player_Raptor();
	break;
	
	case players.oRaptor2:
		Player_Raptor2();
	break;

	case players.oRaptor3:
		Player_Raptor3();
	break;
}

if hp_max = 999 {

	if player == players.oRaptor {
	walk_spd = 2;
	hp_max = 3;
	hp = hp_max;
	attack_frame = 5;
	can_attack = true;
	attack_cooldown = 35; 
	damage = 1;
	knockbackTime = 10;
	DashCooldown = 0;
	}
	if player == players.oRaptor2 {
	walk_spd = 2;
	hp_max = 4;
	hp = hp_max;
	attack_frame = 5;
	can_attack = true;
	attack_cooldown = 35; 
	damage = 1.5;
	knockbackTime = 10;
	DashCooldown = 0;
	}
	if player == players.oRaptor3 {
	walk_spd = 2.5;
	hp_max = 5;
	hp = hp_max;
	attack_frame = 5;
	can_attack = true;
	attack_cooldown = 35; 
	damage = 1.5;
	knockbackTime = 10;
	DashCooldown = 0;
	}

	if player == players.oSpino {
	walk_spd = 1;
	hp_max = 6;
	hp = hp_max;
	attack_frame = 10;
	can_attack = true;
	attack_cooldown = 50; 
	damage = 2;
	knockbackTime = 15;
	StompCooldown = 0;
	}
	if player == players.oSpino2 {
	walk_spd = 1.5;
	hp_max = 7;
	hp = hp_max;
	attack_frame = 10;
	can_attack = true;
	attack_cooldown = 50; 
	damage = 2;
	knockbackTime = 15;
	StompCooldown = 0;
	}
	if player == players.oSpino3 {
	walk_spd = 1.5;
	hp_max = 8;
	hp = hp_max;
	attack_frame = 10;
	can_attack = true;
	attack_cooldown = 50; 
	damage = 2;
	knockbackTime = 15;
	StompCooldown = 0;
	}
}

if hp > hp_max {
	hp = hp_max
}
