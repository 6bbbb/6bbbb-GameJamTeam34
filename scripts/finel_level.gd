extends Node2D
var LockScene = preload("res://scenes/Menus/LockScen.tscn");
var time_gone = 0.0;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CheckSlippers();
	var player = get_tree().current_scene.get_node("World").get_node("Player");
	player.canShoot = true;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#get coins
	$CanvasLayer/lbl_coins.text = str("Coins : " , GameData.GetCoins());
	#timer
	time_gone = Time.get_ticks_msec() / 1000;
	$CanvasLayer/lbl_timer.text =str(time_gone);

func _on_door_coll_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var lock = LockScene.instantiate();
		get_tree().current_scene.get_node("CanvasLayer").add_child(lock);
		#center it
		var screen_size = get_viewport().get_visible_rect().size;
		lock.position = screen_size / 2;

		print("Coll");

func _on_brn_skin_pressed() -> void:
	GameData.ChangeSelectedSlipper(0);


func _on_brn_skin_2_pressed() -> void:
	GameData.ChangeSelectedSlipper(1);


func _on_brn_skin_3_pressed() -> void:
	GameData.ChangeSelectedSlipper(2);
	
func _on_brn_skin_4_pressed() -> void:
	GameData.ChangeSelectedSlipper(3);

func CheckSlippers():
	if not GameData.hasSlipper(0):
		$CanvasLayer/brn_skin.disabled = true;
	if not GameData.hasSlipper(1):
		$CanvasLayer/brn_skin2.disabled = true;
	if not GameData.hasSlipper(2):
		$CanvasLayer/brn_skin3.disabled = true;
	if not GameData.hasSlipper(2):
		$CanvasLayer/brn_skin4.disabled = true;
		


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/Menus/MainMenu.tscn");
