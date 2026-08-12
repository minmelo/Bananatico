extends CharacterBody2D

class_name Player

signal points_scored(points: int)

@onready var animated_sprite_2d = $AnimatedSprite2D as PlayerAnimatedSprite
@onready var area_collision_shape_2d = $Area2D/AreaCollisionShape2D
@onready var body_collision_shape_2d = $BodyCollisionShape2D
@onready var area_2d = $Area2D

@export_group("Locomotion")
@export var speed = 500.00
@export var run_speed_damping = 0.9
@export var jump_velocity = -900
@export_group("")

@export_group("Stomping Enemies")
@export var min_stomp_degree = 35
@export var max_stomp_degree = 145
@export var stomp_y_velocity = -150
@export_group("")

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var is_dead = false

func _ready():
	var hud = get_tree().get_first_node_in_group("hud")
	if hud:
		points_scored.connect(hud.add_score)

func _physics_process(delta):
	
	if not is_on_floor():
		velocity.y += gravity * delta
		
	if Input.is_action_just_pressed("jump")	and is_on_floor():
		velocity.y = jump_velocity
		
	if Input.is_action_just_pressed("jump") and velocity.y < 0:
		velocity.y *= 0.5
		
	var direction = Input.get_axis("left", "right")
	
	if direction:
		velocity.x = lerp(velocity.x, speed * direction, run_speed_damping * delta)
		
	else:
		velocity.x = move_toward(velocity.x, 0, speed * delta)
		
	animated_sprite_2d.trigger_animation(velocity, direction)
		
	move_and_slide()
	
	for i in range(get_slide_collision_count()):
		var colisao = get_slide_collision(i)
		var normal = colisao.get_normal()

		# normal.y > 0 = Player bateu por baixo
		if normal.y > 0:
			var bloco = colisao.get_collider()
			if bloco and bloco.has_method("on_hit_from_baixo"):
				bloco.on_hit_from_baixo()


	
	if position.y > 1000 and not is_dead:
		die()

	
	
	
	if position.y > 1000 and not is_dead:
		die()
	
func die():
	if is_dead:
		return
	is_dead = true
	Global.lives -= 1
	animated_sprite_2d.play("death")
	
	set_physics_process(false)
	var death_tween = get_tree().create_tween()
	death_tween.tween_property(self, "position", position + Vector2(0, -45), 0.5)
	death_tween.chain().tween_property(self, "position", position + Vector2(0, 500), 1)
	death_tween.tween_callback(func():
		if Global.lives > 0:
			get_tree().reload_current_scene()
			print("morreu")
		else:
			get_tree().change_scene_to_file("res://Cenas/tela_derrota.tscn")
)
	
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area is porta:
		get_tree().change_scene_to_file("res://Cenas/jacare.tscn")
	if area is soma:
		get_tree().change_scene_to_file("res://Cenas/FaseSoma.tscn")
	if area is sub:
		get_tree().change_scene_to_file("res://Cenas/FaseSub.tscn")
	if area is div:
		get_tree().change_scene_to_file("res://Cenas/FaseDiv.tscn")
	if area is mult:
		get_tree().change_scene_to_file("res://Cenas/FaseMult.tscn")
	
