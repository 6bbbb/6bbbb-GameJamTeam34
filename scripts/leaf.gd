extends Area2D
@export var number : int;
var LockScene = preload("res://scenes/Menus/LeafScene.tscn");
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("Leaf Shit!");
		var lock = LockScene.instantiate();
		lock.leaf_number = number;
		get_parent().get_tree().current_scene.get_node("CanvasLayer").add_child(lock);
		#center it
		var screen_size = get_viewport().get_visible_rect().size;
		lock.position = screen_size / 2;
