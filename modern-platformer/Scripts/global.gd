extends Node

var Game_over = false
var Game_win = false
var Active_power_up = false
var health = 3
var coins = 0
var Is_in_boss_battle = false
var defeated_boss = false

func reset_values():
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), false)
	Game_over = false
	Game_win = false
	Active_power_up = false
	health = 3
	coins = 0
	Is_in_boss_battle = false
	defeated_boss = false
