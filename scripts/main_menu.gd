extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass;
	

#shop
func _on_btn_shop_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shop/shop.tscn");

#start game
func _on_btn_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Finel_Level.tscn");


#quit game
func _on_btn_quit_pressed() -> void:
		get_tree().quit();


func _on_btn_dailay_rewards_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Menus/daily_rewards_menu.tscn");
