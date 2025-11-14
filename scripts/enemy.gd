extends CharacterBody2D

@export var Health = 100;
@export var Speed = 20;
@onready var Target : CharacterBody2D =  get_tree().get_nodes_in_group("player")[0];

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$lbl_damge.visible = false;
	$health_bar.value = Health;
	
func _process(delta: float) -> void:
	follow_player();
	
#Whene a slipper enter
func _on_area_2d_body_entered(body: Node2D) -> void:
	damage(body);
	
func damage(body: Node2D):
	
	if body.is_in_group("weapons") :
		$AudioStreamPlayer2D.play();
		body.queue_free();
		var damage = GameData.SelectedSlipper["damage"];
		print(str("Damage : ", damage));
		$lbl_damge.text = str("-",damage);
		$lbl_damge.visible = true;
		await get_tree().create_timer(0.15).timeout; #wait for 0.1 seconds
		$lbl_damge.visible = false;
		#add coin
		GameData.AddCoin(4);
		#Caculate the health
		Health -= damage;
		if Health <= 0:
			queue_free();
		$health_bar.value = Health;
	elif body.is_in_group("player"):
		body.Damage();
	
func follow_player():
	var direction = (Target.position - global_position).normalized();
	velocity = direction * Speed;
	#look_at(Target.position);
	move_and_slide();
