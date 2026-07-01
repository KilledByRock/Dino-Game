event_inherited();

hp_max = 3;
hp = hp_max; 

// assign sprites
s_idle = sEnemyRaptorIdle;
s_walk = sEnemyRaptorWalk;
s_attack = sEnemyRaptorAttack;
s_dead = sEnemyRaptorDead;
s_hurt = sEnemyRaptorHurt;
o_EnemyHitbox = oEnemyRaptorHitbox

//are we chasing the player
alert = false;
//distance we can start chasing the player
alert_dis = 160;
attack_angle = irandom(360);
//set distance we stop from the player
attack_dis = 0;

//the frame we perfom an attack
attack_frame = 5;
//can we attack
can_attack = true;
//attack delay
attack_cooldown = 35; 
//how much damage do we deal
damage = 1;
//how long do we knock back the player for
knockbackTime = 10;

//create path resource
path = path_add();
//speed we chase the player
move_spd = 2;
//set delay for calculating path
calc_path_delay = 30;
//set a timer for when we calc a path
calc_path_timer = irandom(60);

food = (hp_max - damage)