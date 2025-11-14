extends CharacterBody2D


const Speed = 60.0
const JUMP_VELOCITY = -400.0
var slipper_path = preload("res://scenes/weapon.tscn");
var direction = 0;
var canShoot = false ;
var health = 100;
func _ready() -> void:
	$Animation_Character/health_bar.value = health;
	
func _physics_process(delta: float) -> void:
	moving();
	shot();
	MainMenu()

func moving():
	#animations
	AnimationMoving();
	#moving 
	Moving();

func shot():
	if Input.is_action_just_pressed("ui_accept"):
		if canShoot:
			$CollisionShape2D.look_at(get_global_mouse_position());
			var slipper = slipper_path.instantiate();
			slipper.pos = position;
			slipper.rota = rotation;
			slipper.dir = $CollisionShape2D.rotation ;
			get_parent().add_child(slipper);
			$audio_throw.play();
		
func MainMenu():
	if Input.is_action_just_pressed("escap"):
		get_tree().change_scene_to_file("res://scenes/Menus/MainMenu.tscn");

func AnimationMoving():
	var anim = "idle";
	if Input.is_action_pressed("ui_right"):
		anim="walk_right"
	elif Input.is_action_pressed("ui_left"):
		anim = "walk_left"
	elif Input.is_action_pressed("ui_up"):
		anim = "walk_forward";
	elif Input.is_action_pressed("ui_down"):
		anim = "walk_back"
	
	if str($Animation_Character.animation) != anim:
		$Animation_Character.play(str(anim));
	
func Moving():
	var direction = Vector2.ZERO;
		
	if Input.is_action_pressed("ui_left"):
		direction.x = -1;
		
	if  Input.is_action_pressed("ui_right"):
		direction.x = 1;
		
	if  Input.is_action_pressed("ui_up"):
		direction.y = -1;
		
	if  Input.is_action_pressed("ui_down"):
		direction.y = 1;
		
	velocity = direction * Speed
	move_and_slide();

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("Finish The Game!");
		get_tree().change_scene_to_file("res://scenes/Menus/MainMenu.tscn");


func Damage():
	health -= 5; 
	$Animation_Character/health_bar.value = health;
	if health <= 0 : 
		get_tree().change_scene_to_file("res://scenes/Menus/MainMenu.tscn");

func CoinSound():
	$audio_coin.play();
	
