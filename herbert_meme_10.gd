extends Sprite2D
var x_scale = 1
var y_sclae = 1

var i = 0
var h = 23
var o = 23

var goToX 
var goToY
var rng = RandomNumberGenerator.new()
var doBreak = false
var someMathShit

var theBoyCanMove = true

func grow_and_srink():
	await get_tree().create_timer(0.3).timeout
	if i < 15:
		x_scale = x_scale + 0.0005
		y_sclae = y_sclae + 0.001
		i = i + 1
		scale = Vector2(x_scale,y_sclae)
	elif i == 15:
		h = 0
		i = i + 1
	
	if h < 15:
		x_scale = x_scale - 0.001
		y_sclae = y_sclae - 0.0015
		h = h + 1
		scale = Vector2(x_scale,y_sclae)
	elif h == 15:
		o = 0
		h = h + 1
		
	if o < 15:
		x_scale = x_scale + 0.0005
		y_sclae = y_sclae + 0.0005
		o = o + 1
		scale = Vector2(x_scale,y_sclae)
	elif h == 15:
		i = 0
		o = o + 1


func he_be_smoving_round():
	
	if doBreak == false:  #this is just so he can't double up on locations to move
		doBreak = true
		print(global_position)
		goToX = rng.randf_range(141, 965)   #randomly where he goes 
		goToY = rng.randf_range(503, 681)
		await get_tree().create_timer(2.0).timeout
		doBreak = false
	someMathShit = (goToX + goToY)/ 600   # speed for the boy to move
	global_position.x = move_toward(global_position.x, goToX, someMathShit) #moves to the locations
	global_position.y = move_toward(global_position.y, goToY, someMathShit)
	#x 141 - 965
	#y 503 - 681

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	grow_and_srink()
	if theBoyCanMove == true:
		he_be_smoving_round()
	
