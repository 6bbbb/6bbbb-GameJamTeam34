extends Control

var CurrentIndex : int;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.

func SetData(index : int):
	CurrentIndex = index;
	var Slipper = GameData.GetAllSlippers()[index];
	if not Slipper:
		return;
	if  Slipper["own"] == true:
		$Panel/btn_buy.text = str("Own!");
		$Panel/btn_buy.disabled = true;
		
	var img = load(Slipper["skin_path"]);
	$Panel/lbl_name.text =str (Slipper["name"]);
	$Panel/lbl_damage.text =str("Damage : " ,Slipper["damage"]);
	$Panel/lbl_speed.text =str("Speed : ",Slipper["speed"]);
	$Panel/lbl_price.text =str("Price : " ,Slipper["price"]);
	$Panel/image.texture = img;
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_btn_buy_pressed() -> void:
	if GameData.BuySlipper(CurrentIndex) :
		print("Buy opertation Succed!");
		get_tree().reload_current_scene();
	else:
		print("Buy opertation Faild");
		
		
