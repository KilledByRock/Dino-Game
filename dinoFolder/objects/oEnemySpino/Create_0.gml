event_inherited();

hp_max = 7;
hp = hp_max; 

// assign sprites
s_idle = sEnemySpinoIdle;
s_walk = sEnemySpinoWalk;
s_attack = sEnemySpinoAttack;
s_dead = sEnemySpinoDead;
s_hurt = sEnemySpinoHurt;
o_EnemyHitbox = oEnemySpinoHitbox

//are we chasing the player
alert = false;
//distance we can start chasing the player
alert_dis = 160;
attack_angle = irandom(360);
//set distance we stop from the player
attack_dis = 0;

//the frame we perfom an attack
attack_frame = 10;
//can we attack
can_attack = true;
//attack delay
attack_cooldown = 50; 
//how much damage do we deal
damage = 2;
//how long do we knock back the player for
knockbackTime = 15;

//create path resource
path = path_add();
//speed we chase the player
move_spd = 1;
//set delay for calculating path
calc_path_delay = 30;
//set a timer for when we calc a path
calc_path_timer = irandom(60);

food = (hp_max - damage)