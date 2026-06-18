extends CharacterBody2D

@export var speed = 70 # Vitesse de déplacement du joueur
var input_movement = Vector2.ZERO # Variable de stockage du mouvement

func _physics_process(delta: float) -> void:
	input_movement = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") # Récupérer le vecteur de mouvement
	
	
	# Si le joueur a appuyé sur une touche
	if input_movement != Vector2.ZERO:
		velocity = input_movement * speed
		
	if input_movement == Vector2.ZERO:
		velocity = Vector2.ZERO
	
	move_and_slide()	
