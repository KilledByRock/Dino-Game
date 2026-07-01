state = states.IDLE;
player = players.player;

hp_max = 999;
hp = hp_max;

walk_spd = 2;
rSpeed = 2;
sSpeed = 1

//the frame we perfom an attack
attack_frame = 5;
//can we attack
can_attack = true;
//attack delay
attack_cooldown = 30; 
//how much damage do we deal
damage = 4;
//how long do we knock back the enemies for
knockbackTime = 10;

//ensures you can restart after death animation
ready_to_restart = false

//init prev positions
xp = x;
yp = y;
facing = 1;
hsp = 0;
vsp = 0;

//hurt frames
hurt_time = 30;
flash_initial = 16;
flash = flash_initial/2;

//assign sprites
sPlayerIdle = sPlayer;
sPlayerWalk = sPlayer;
sPlayerAttack = sPlayer;
sPlayerDead = sPlayer;
sPlayerHurt = sPlayer;
sPlayerGacha = sPlayer;
sDash = sPlayer
sStomp = sPlayer

//Spino var
StompKnockbackTime = knockbackTime * 1.5;
StompCooldownMax = 10;
StompDurationMax = 10;
StompSpeed = walk_spd * 0.75 ;
StompCooldown = 0;
StompDuration = StompDurationMax;

//Raptor var
DashCooldownMax = 10;
DashDurationMax = 10;
DashSpeed = walk_spd * 2 ;
DashCooldown = 0;
DashDuration = DashDurationMax;