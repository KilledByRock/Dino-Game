//macros
#macro CAN_ATTACK  0
#macro HURT        1

//enums
enum states {
	IDLE,
	MOVE,
	ATTACK,
	DEAD,
	KNOCKBACK,
	EAT,
	DASH,
	STOMP,
}

enum players {
	player,
	oRaptor,
	oRaptor2,
	oRaptor3,
	oSpino,
	oSpino2,
	oSpino3,
}

//globalvar
globalvar selectedPlayer
globalvar levelClear
globalvar death_count
globalvar _eaten
globalvar TotalKills
globalvar TotalKillsNeeded

globalvar raptors
globalvar raptor
globalvar raptor2
globalvar raptor3
globalvar spinos
globalvar spino
globalvar spino2
globalvar spino3
