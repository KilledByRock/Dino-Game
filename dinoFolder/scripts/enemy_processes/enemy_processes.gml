function calc_entity_movement() {
	//move the enemy and apply drag
	
	//apply movement
	x += hsp;
	y += vsp;
	
	//slowdown
	hsp *= global.drag
	vsp *= global.drag
	
	check_if_stopped();
}

function calc_knockback_movement() {
	//moves enemy, and applys drag durring knockback
	
	//apply movement
	x+=hsp;
	y+=vsp;
	
	//slowdown
	hsp *= 0.91;
	vsp *= 0.91;
	
	check_if_stopped();
	
	//exit state
	if knockbackTime <= 0 state = states.IDLE;
}

function check_facing() {
	//check which way we are moving and set facing
	if knockbackTime <= 0 {
		var _facing = sign(x - xp);
		if _facing != 0 facing = _facing;
	}
}

function check_if_stopped() {
	if abs(hsp) < 0.1 hsp = 0;
	if abs(vsp) < 0.1 vsp = 0;
}

function check_for_player(){

	if (oPlayer).state == states.DEAD exit;
	
	//check if the player is close enough to start chasing them
	var _dis = distance_to_object (oPlayer);
	
	//can we chase the player? or already alert and out of attack distance?
	if ((_dis <= alert_dis) or alert) and _dis > attack_dis {
		//enemy is now alert
		alert = true;
		
		//should we calc our path
		if calc_path_timer-- <= 0 {
			//reset timer
			calc_path_timer = calc_path_delay;
		
			//can we make a path to the player
			if x == xp and y == yp var _type = 0 else var _type = 1
			var _found_player = mp_grid_path(global.mp_grid, path, x, y, oPlayer.x, oPlayer.y, _type);
		
			//start path if we can reach player
			if _found_player {
				path_start(path, move_spd, path_action_stop, false);
				}
			}
		} else {
			//are we close enough to attack
			if _dis <= attack_dis {
				path_end();
				state = states.ATTACK
			}
		}
	}



function enemy_anim(){
	switch(state) {
		case states.IDLE:
			sprite_index = s_idle;
			show_hurt();
		break;
		case states.MOVE:
			sprite_index = s_walk;
			show_hurt();
		break;
		case states.ATTACK:
			sprite_index = s_attack;
		break;
		case states.KNOCKBACK:
			show_hurt();
		break;
		case states.DEAD:
			sprite_index = s_dead;
		break;
	}
	//set depth
	depth = -bbox_bottom;
	//update prev position
	xp = x;
	yp = y;
}

function perform_attack() {
	//attack player when we are on the correct frame
	
	if image_index >= attack_frame and can_attack {
		//reset for next attack
		can_attack = false;
		alarm[0] = attack_cooldown;
		
		//get attack direction
		var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);
		
		//get attack position
		var _xx = x + lengthdir_x(attack_dis, _dir);
		var _yy = y + lengthdir_y(attack_dis, _dir);
		
		//create hitbox and pass our variables to the hitbox
		var _inst = instance_create_layer(_xx, _yy, "instances", o_EnemyHitbox);
		_inst.owner_id = id;
		_inst.damage = damage;
		_inst.knockbackTime = knockbackTime;
	}
}

function show_hurt() {
	//show the hurt sprite when being knocked back
	
	if knockbackTime-- > 0 sprite_index = s_hurt;
}
//checks if dead
function DeathCheck() {
	if _checked = false {
		ds_list_add(death_count, "dead")
		_checked = true
	}
}