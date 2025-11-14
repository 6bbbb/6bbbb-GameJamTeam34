extends Node2D

var WeaponScene = preload("res://scenes/shop/WeaponItem.tscn");
@onready var grid_container = $ScrollContainer/GridContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#load coins
	$Panel/lbl_coins.text = str("Coins : " , GameData.GetCoins());
	#load slippers
	for  SlipperIndex in GameData.GetAllSlippers().size():
		var item = WeaponScene.instantiate();
		item.SetData(SlipperIndex);
		grid_container.add_child(item);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_btn_back_pressed() -> void:
		get_tree().change_scene_to_file("res://scenes/Menus/MainMenu.tscn");
