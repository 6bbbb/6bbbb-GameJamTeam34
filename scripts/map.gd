extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#check slippers
	CheckSlippers();
	#hide mouse cursor
	var img : Image = Image.load_from_file("res://images/crosshair.png");
	img.resize(20,20)
	Input.set_custom_mouse_cursor(img);
	#temp
	var file = FileAccess.open("res://data/Weapons.json" , FileAccess.WRITE);
	if file :
		file.store_string(JSON.stringify(GameData.Slippers , "\t"));
		file.close();
		print("save done!")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$CanvasLayer/lbl_coins.text = str( "Coins : " , GameData.GetCoins())
	pass


func _on_brn_skin_pressed() -> void:
	GameData.ChangeSelectedSlipper(0);


func _on_brn_skin_2_pressed() -> void:
	GameData.ChangeSelectedSlipper(1);


func _on_brn_skin_3_pressed() -> void:
	GameData.ChangeSelectedSlipper(2);

func CheckSlippers():
	if not GameData.hasSlipper(0):
		$CanvasLayer/brn_skin.disabled = true;
	if not GameData.hasSlipper(1):
		$CanvasLayer/brn_skin2.disabled = true;
	if not GameData.hasSlipper(2):
		$CanvasLayer/brn_skin3.disabled = true;
