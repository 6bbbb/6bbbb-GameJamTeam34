extends CharacterBody2D

#moving
var pos   :Vector2;
var dir   : float;
var rota  : float;

#Properties
var speed  = 400;
var damage = 1;



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position = pos;
	global_rotation = rota;
	#Set properties
	$sprite.texture = load(GameData.SelectedSlipper["skin_path"]);
	speed = GameData.SelectedSlipper["speed"];
	damage = GameData.SelectedSlipper["damage"];
	
	#destroy self after time
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity = Vector2(speed,0).rotated(dir);
	move_and_slide();
	rotation += 3.4 * delta;
	
func destroy_self():
	queue_free(); 


func _on_timer_timeout() -> void:
	destroy_self();
