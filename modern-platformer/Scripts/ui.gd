extends Node2D
#remember to put correct level scenes
@onready var level_one = preload("res://Scenes/level_one.tscn")
@onready var level_two = preload("res://Scenes/level_two.tscn")
@onready var level_three = preload("res://Scenes/level_three.tscn")

func _ready():
	$Menu.visible = true
	$InGame.visible = false
	$GameOver.visible = false
	$GameWin.visible = false
	

func _process(delta):
	if Global.Game_win == true:
		$Menu.visible = false
		$InGame.visible = false
		$GameOver.visible = false
		$GameWin.visible = true
	if Global.Game_over == true:
		$Menu.visible = false
		$InGame.visible = false
		$GameOver.visible = true
		$GameWin.visible = false

	
	
	$InGame/TextCounter/Label.text = str(Global.coins)
	$GameWin/LabelCoins.text = "Coins:" + str(Global.coins)
	
	update_current_hearts()
	
func update_current_hearts():
	if Global.health >= 3:
		Global.health = 3
		$InGame/Hearts/NormalHearts/H1.visible = true
		$InGame/Hearts/NormalHearts/H2.visible = true
		$InGame/Hearts/NormalHearts/H3.visible = true
	elif Global.health == 2:
		$InGame/Hearts/NormalHearts/H1.visible = true
		$InGame/Hearts/NormalHearts/H2.visible = true
		$InGame/Hearts/NormalHearts/H3.visible = false
	elif Global.health == 1:
		$InGame/Hearts/NormalHearts/H1.visible = true
		$InGame/Hearts/NormalHearts/H2.visible = false
		$InGame/Hearts/NormalHearts/H3.visible = false
	elif Global.health <= 0:
		$InGame/Hearts/NormalHearts/H1.visible = false
		$InGame/Hearts/NormalHearts/H2.visible = false
		$InGame/Hearts/NormalHearts/H3.visible = false
	
	if Global.Active_power_up == true:
		$InGame/Hearts/PowerHearts.visible = true
	else:
		$InGame/Hearts/PowerHearts.visible = false


func _on_button_mute_pressed() -> void:
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), true)

func _on_button_level_one_pressed() -> void:
	$Menu.visible = false
	$InGame.visible = true
	var new_level = level_one.instantiate()
	add_sibling(new_level)

func _on_button_level_two_pressed() -> void:
	$Menu.visible = false
	$InGame.visible = true
	var new_level = level_two.instantiate()
	add_sibling(new_level)

func _on_button_level_three_pressed() -> void:
	$Menu.visible = false
	$InGame.visible = true
	var new_level = level_three.instantiate()
	add_sibling(new_level)

func _on_button_menu_pressed() -> void:
	Global.reset_values()
	get_tree().reload_current_scene()
