function reset_variables() {
	up = 0;
	left = 0;
	right = 0;
	down = 0;
	vmove = 0;
	hmove = 0;
	melee = 0;
}

function get_input() {
	if keyboard_check(ord("W")) up    = 1;
	if keyboard_check(ord("A")) left  = 1;
	if keyboard_check(ord("S")) down = 1;
	if keyboard_check(ord("D")) right  = 1;
	if keyboard_check(vk_space) melee = 1;
	
	if room = rm_dino {
	if keyboard_check(ord("W")) up    = 0;
	if keyboard_check(ord("A")) left  = 0;
	if keyboard_check(ord("S")) down = 0;
	if keyboard_check(ord("D")) right  = 0;
	if keyboard_check(vk_space) melee = 0;
	}
}

function calc_movement() {
	hmove = right - left;
	vmove = down - up;
	
	if hmove != 0 facing = hmove;
	
	if hmove != 0 or vmove != 0 {
		
		//get direction we are moving
		var _dir = point_direction(0, 0, hmove, vmove)
		
		//get distance we are moving
		hmove = lengthdir_x(walk_spd, _dir);
		vmove = lengthdir_y(walk_spd, _dir);
		
		//add movement to player's position
		x+= hmove;
		y+= vmove;
	}
	//apply knockback movement
	x += hsp;
	y += vsp;
	
	//apply drag to knockback
	switch(state) {
		default: var _drag = 0.15; break;
		case states.DEAD: var _drag = 0.08; break;
	}
	hsp = lerp(hsp, 0, _drag);
	vsp = lerp(hsp, 0, _drag);
}

function collision() {
	//Set Target Values
	var _tx = x;
	var _ty = y;
	
	//Move Back to last position, out of collision
	x = xprevious;
	y = yprevious;
	
	//Get max Distance we want to move
	var _disx = ceil(abs(_tx - x));
	var _disy = ceil(abs(_ty - y));
	
	//ensure we are using integers if we are colliding with the x/y axis
	if place_meeting(x + _disx * sign(_tx - x), y, oSolid) x = round(x);
	if place_meeting(x, y + _disy * sign(_ty - y), oSolid) y = round(y);
	
	//move as far in x and y before hitting the soild
	repeat (_disx) {
		if !place_meeting(x + sign(_tx - x), y, oSolid) x += sign(_tx - x);
	}
	repeat (_disy) {
		if !place_meeting(x, y + sign(_ty - y), oSolid) y += sign(_ty - y);
	}
}

function anim() {
	switch(state) {
		default:
			if room = rm_dino {
					sprite_index = sPlayerGacha
				} else {
					if hmove != 0 or vmove != 0 {
						sprite_index = sPlayerWalk
					} else {
						sprite_index = sPlayerIdle
					}
				}
			break;
			case states.DEAD:
				sprite_index = sPlayerDead
			break;
			case states.ATTACK:
				sprite_index = sPlayerAttack;
			break;
			case states.KNOCKBACK:
				sprite_index = sPlayerHurt
			break;
			case states.EAT:
				sprite_index = sEat
			break;
			case states.DASH:
				sprite_index = sDash
			break;
			case states.STOMP:
				sprite_index = sStomp
			break;
	}
	
}

function attack() {
	if melee != 0 {
		state = states.ATTACK
		can_attack = false;
		alarm[0] = attack_cooldown;
		//hitbox
		 var _inst = instance_create_layer(x, y, "instances", oPlayerHitbox);
			_inst.owner_id = id;
			_inst.damage = damage;
			_inst.knockbackTime = knockbackTime;
	}
}
	
function Player_Raptor() {
	switch(state) {
	default:
		reset_variables();
		
		eat();

		get_input();

		attack();

		calc_movement();

		anim();
		
		dash();
	break;
	case states.KNOCKBACK:
		reset_variables();
		
		calc_movement();
		
		if knockbackTime-- <= 0 state = states.IDLE;
		
		anim();
	break;
	case states.DEAD:
		reset_variables();
		
		calc_movement();
		
		if ready_to_restart and mouse_check_button_pressed(mb_left) game_restart()
		
		anim();
	break;
}


//assign sprites
sPlayerIdle = sRaptorIdle1;
sPlayerWalk = sRaptorWalk1;
sPlayerAttack = sRaptorAttack1;
sPlayerDead = sRaptorDead1;
sPlayerHurt = sRaptorHurt1;
oPlayerHitbox = oRaptorHitbox;
sPlayerGacha = sRaptorGacha1;
sEat = sRaptorAttack1;
sDash = sRaptorDash1;
}
function Player_Raptor2() {
	switch(state) {
	default:
		reset_variables();
		
		eat();

		get_input();

		attack();

		calc_movement();

		anim();
		
		dash();
	break;
	case states.KNOCKBACK:
		reset_variables();
		
		calc_movement();
		
		if knockbackTime-- <= 0 state = states.IDLE;
		
		anim();
	break;
	case states.DEAD:
		reset_variables();
		
		calc_movement();
		
		if ready_to_restart and mouse_check_button_pressed(mb_left) game_restart()
		
		anim();
	break;
}


//assign sprites
sPlayerIdle = sRaptorIdle2;
sPlayerWalk = sRaptorWalk2;
sPlayerAttack = sRaptorAttack2;
sPlayerDead = sRaptorDead2;
sPlayerHurt = sRaptorHurt2;
oPlayerHitbox = oRaptorHitbox;
sPlayerGacha = sRaptorGacha2;
sEat = sRaptorAttack2;
sDash = sRaptorDash2;
}
function Player_Raptor3() {
	switch(state) {
	default:
		reset_variables();
		
		eat();

		get_input();

		attack();

		calc_movement();

		anim();
		
		dash();
	break;
	case states.KNOCKBACK:
		reset_variables();
		
		calc_movement();
		
		if knockbackTime-- <= 0 state = states.IDLE;
		
		anim();
	break;
	case states.DEAD:
		reset_variables();
		
		calc_movement();
		
		if ready_to_restart and mouse_check_button_pressed(mb_left) game_restart()
		
		anim();
	break;
}


//assign sprites
sPlayerIdle = sRaptorIdle3;
sPlayerWalk = sRaptorWalk3;
sPlayerAttack = sRaptorAttack3;
sPlayerDead = sRaptorDead3;
sPlayerHurt = sRaptorHurt3;
oPlayerHitbox = oRaptorHitbox;
sPlayerGacha = sRaptorGacha3;
sEat = sRaptorAttack3;
sDash = sRaptorDash3;
}

function Player_Spino() {
switch(state) {
	default:
		reset_variables();
		
		eat();

		get_input();

		attack();

		calc_movement();

		anim();
		
		stomp();
	break;
	case states.KNOCKBACK:
		reset_variables();
		
		calc_movement();
		
		if knockbackTime-- <= 0 state = states.IDLE;
		
		anim();
	break;
	case states.DEAD:
		reset_variables();
		
		calc_movement();
		
		if ready_to_restart and mouse_check_button_pressed(mb_left) game_restart()
		
		anim();
	break;
}

//assign sprites
sPlayerIdle = sSpinoIdle1;
sPlayerWalk = sSpinoWalk1;
sPlayerAttack = sSpinoAttack1;
sPlayerDead = sSpinoDead1;
sPlayerHurt = sSpinoHurt1;
oPlayerHitbox = oSpinoHitbox;
sPlayerGacha = sSpinoGacha1;
sEat = sSpinoAttack1;
sStomp = sSpinoStomp1;
}
function Player_Spino2() {
switch(state) {
	default:
		reset_variables();
		
		eat();

		get_input();

		attack();

		calc_movement();

		anim();
		
		stomp();
	break;
	case states.KNOCKBACK:
		reset_variables();
		
		calc_movement();
		
		if knockbackTime-- <= 0 state = states.IDLE;
		
		anim();
	break;
	case states.DEAD:
		reset_variables();
		
		calc_movement();
		
		if ready_to_restart and mouse_check_button_pressed(mb_left) game_restart()
		
		anim();
	break;
}

//assign sprites
sPlayerIdle = sSpinoIdle2;
sPlayerWalk = sSpinoWalk2;
sPlayerAttack = sSpinoAttack2;
sPlayerDead = sSpinoDead2;
sPlayerHurt = sSpinoHurt2;
oPlayerHitbox = oSpinoHitbox;
sPlayerGacha = sSpinoGacha2;
sEat = sSpinoAttack2;
sStomp = sSpinoStomp2;
}
function Player_Spino3() {
switch(state) {
	default:
		reset_variables();
		
		eat();

		get_input();

		attack();

		calc_movement();

		anim();
		
		stomp();
	break;
	case states.KNOCKBACK:
		reset_variables();
		
		calc_movement();
		
		if knockbackTime-- <= 0 state = states.IDLE;
		
		anim();
	break;
	case states.DEAD:
		reset_variables();
		
		calc_movement();
		
		if ready_to_restart and mouse_check_button_pressed(mb_left) game_restart()
		
		anim();
	break;
}

//assign sprites
sPlayerIdle = sSpinoIdle3;
sPlayerWalk = sSpinoWalk3;
sPlayerAttack = sSpinoAttack3;
sPlayerDead = sSpinoDead3;
sPlayerHurt = sSpinoHurt3;
oPlayerHitbox = oSpinoHitbox;
sPlayerGacha = sSpinoGacha3;
sEat = sSpinoAttack3;
sStomp = sSpinoStomp3;
}

function selectPlayer() {
	
	player = players.player

	if selectedPlayer = false {
		
		spino = false
		spino2 = false
		spino3 = false
		raptor = false
		raptor2 = false
		raptor3 = false
		
		randomize()
		var _random = irandom(5)
	
		if _random = 0 {
			player = players.oRaptor
			raptor = true
		}
		if _random = 1 {
			player = players.oRaptor2
			raptor2 = true
		}
		if _random = 2 {
			player = players.oRaptor3
			raptor3 = true
		}
		if _random = 3 {
			player = players.oSpino
			spino = true
		}
		if _random = 4 {
			player = players.oSpino2
			spino2 = true
		}
		if _random = 5 {
			player = players.oSpino3
			spino3 = true
		}
		selectedPlayer = true
	}
}
function eat() {
	if keyboard_check_pressed(ord("E")) {
		if hp < hp_max {
			var _inst = instance_create_layer(x, y, "instances", oPlayerHitbox);
			var _tx = oPlayerHitbox.x
			var _ty = oPlayerHitbox.y
			var _plr = oPlayer
			if instance_place(_tx, _ty, oEnemyPar) {
				var _enemy = instance_nearest(_tx, _ty, oEnemyPar)
				if  instance_nearest(_tx, _ty, oEnemyPar)._checked = true {
					state = states.EAT
					hp += _enemy.food
					_plr.owner_id = oPlayer;
					_plr.damage = damage;
					_plr.knockbackTime = knockbackTime
					instance_destroy(_enemy)
					_eaten ++
				}
			}
		}
		state = states.IDLE
	}
}

function dash() {
	var _plr = oPlayer
	DashDuration --
	var xx = x + DashSpeed*(sign(x - xprevious))
	var yy = y + DashSpeed*(sign(y - yprevious))
	if keyboard_check_pressed(vk_shift)	{ 
		if _plr.DashCooldown <= 0 {
			DashCooldown = DashCooldownMax
			walk_spd = DashSpeed
			DashDuration = DashDurationMax
			state = states.DASH
			 var _inst = instance_create_layer(xx, yy, "instances", oRaptorDashHitbox);
			_inst.owner_id = id;
			_inst.damage = damage;
			_inst.knockbackTime = knockbackTime;
			audio_play_sound(Dash, 1, 0) 
		}
	} if DashDuration <= 0 {
		state = states.IDLE
		walk_spd = _plr.rSpeed
		DashCooldown --
		HudDashCooldown = true
	}
}

function stomp() {
	var _plr = oPlayer
	StompDuration --
	if keyboard_check_pressed(vk_shift)	{ 
		if _plr.StompCooldown <= 0 {
			StompCooldown = StompCooldownMax
			walk_spd = 0
			StompDuration = StompDurationMax
			state = states.STOMP
			var _inst = instance_create_layer(x, y, "instances", oSpinoStompHitbox);
			_inst.owner_id = id;
			_inst.damage = damageStomp;
			_inst.knockbackTime = StompKnockbackTime;
			instance_create_layer(x, (y + 10), "tiles_floor_marks", oStompMark);
			audio_play_sound(Stomp, 1, 0) 
			}
	} if StompDuration <= 0 {
		state = states.IDLE
		walk_spd = sSpeed
		StompCooldown --
		instance_destroy(oSpinoStompHitbox)
		instance_destroy(oStompMark)
	}
}
