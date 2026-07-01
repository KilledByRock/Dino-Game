function damage_entity(_tid, _sid, _damage, _time) {
	//damage target, and return dead status
	//@arg tid    real  target_id
	//@arg sid    real  source_id
	//@arg damage real  how much damage to deal
	//@arg time   real  how long to knockback the target
	
	
	
	with(_tid){
		if alarm [HURT] > 0 or state == states.DEAD exit;
		hp -= _damage;
		var _dead = is_dead();
		path_end();
		//set knockback distance
		if _dead var _dis = 5 else var _dis = 3
		var _dir = point_direction(_sid.x, _sid.y, x, y);
		hsp += lengthdir_x(_dis, _dir);
		vsp += lengthdir_y(_dis, _dir);
		calc_path_delay = _time
		alert = true;
		knockbackTime = _time;
		alarm[HURT] = hurt_time;
		if !_dead state = states.KNOCKBACK
		image_index = 0
		return _dead
	}
}

function is_dead() {
	//checks if the instance running this is dead?
	if state != states.DEAD {
		if hp <= 0 {
			state = states.DEAD;
			hp = 0;
			image_index = 0;
			//set death sound
			switch(object_index) {
				default:
					//play sound
					break;
					case oPlayer:
						//player death sound
						audio_play_sound(Death, 1, 0) 
					break;
			}
				return true;
		}
	} else return true;
}

function show_healthbar() {
	//show healthbars above entities heads
	if hp != hp_max and hp > 0 {
		draw_healthbar(x-7, y-16, x+7, y-14, hp/hp_max*100, $003300, $3232FF, $00B200, 0, 1, 1);
	}
}

function end_level() {
	TotalKillsNeeded = (instance_number(oEnemyPar) + _eaten)
	TotalKills = ds_list_size(death_count); 
	if TotalKills> 1 {
		if TotalKills >= TotalKillsNeeded {
			levelClear = true
		}
	}
}