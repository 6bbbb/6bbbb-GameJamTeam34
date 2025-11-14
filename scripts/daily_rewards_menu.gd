extends Node2D


func GetReward():
	GameData.GotReward();
	get_tree().reload_current_scene();

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PrepareRewards();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func PrepareRewards():
	var loginDays = GameData.GetLoggedinDays();
	if  loginDays< 6 :
		var rewardsButtons = [$Control/btn_day1 ,$Control/btn_day2 , $Control/btn_day3 , $Control/btn_day4 , $Control/btn_day5 , $Control/btn_day6];
		if GameData.isRewardGot() :
			rewardsButtons[loginDays].text = "Got!";
		else:
			rewardsButtons[loginDays].disabled = false;
		return;
	$btn_day7.disabled = false;
func _on_btn_day_7_pressed() -> void:
	GameData.BuySlipper(3);
	GetReward();


func _on_btn_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Menus/MainMenu.tscn");


func _on_btn_day_1_pressed() -> void:
	GameData.AddCoin(10);
	GetReward();
	


func _on_btn_day_2_pressed() -> void:
	GameData.AddCoin(20);
	GetReward();


func _on_btn_day_3_pressed() -> void:
	GameData.AddCoin(30);
	GetReward();


func _on_btn_day_4_pressed() -> void:
	GameData.AddCoin(40);
	GetReward();


func _on_btn_day_5_pressed() -> void:
	GameData.AddCoin(50);
	GetReward();


func _on_btn_day_6_pressed() -> void:
	GameData.AddCoin(60);
	GetReward();
	
