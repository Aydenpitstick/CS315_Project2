extends Node2D

var health = 3
var coins = 0
var key = false

@onready var uiNode = get_node("/root/UI")
@onready var txtHealth = uiNode.get_node("Health")
@onready var txtCoins = uiNode.get_node("Coins")
@onready var checkKey = uiNode.get_node("Key?")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	txtHealth.text = "Health: " + str(health)
	txtCoins.text = "Coins: " + str(coins)
	checkKey.button_pressed = false

func dealDamage():
	health = health - 1
	txtHealth.text = "Health: " + str(health)
	
	if health <= 0:
		get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
		reset()

func gainCoin():
	coins = coins + 1
	txtCoins.text = "Coins: " + str(coins)

func collectKey():
	key = true
	if key == true:
		checkKey.button_pressed = true

func reset():
	health = 3
	txtHealth.text = "Health: " + str(health)
	key = false
	checkKey.button_pressed = false
	coins = 0
	txtCoins.text = "Coins: " + str(coins)
	
func goal():
	if key == true:
		if get_tree().current_scene.scene_file_path == "res://Scenes/level_two.tscn":
			get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
		else:
			get_tree().change_scene_to_file("res://Scenes/next_level.tscn")
		reset()
