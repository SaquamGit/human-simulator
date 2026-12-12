extends Node2D

@onready var heartbeat = $heartbeat
@onready var heartbeatwav1 = $Heartbeat1
@onready var heartbeatwav2 = $Heartbeat2
@onready var heartmon = $"Heart-monitor"
var last := 0                         # time of last heartbeat
var timep = 0.0                       # p for previous 
var elapsed_times: Array[float] = []
const MAX_SIZE := 5                   # max size of array
var heart_amt := 0.0
const SPEED := 32.0


func _ready():
	heartmon.stop()
	
	
func _process(delta):
	
	var h = 4.0 if Input.is_action_pressed("heartbeat") else 0.0
	heart_amt = move_toward(heart_amt, h, SPEED * delta)
	update_heart(heartmon, heart_amt)
	
	if Input.is_action_just_pressed("heartbeat"): 
		heartbeatwav1.play()
		last = Time.get_ticks_msec()
		
		
		
		elapsed_times.append(last / 1000.0 - timep)
		if elapsed_times.size() > MAX_SIZE:
			elapsed_times.pop_front()
		timep = last / 1000.0
	
	if Input.is_action_just_released("heartbeat"):
		heartbeatwav2.play()
	
	
	
	if elapsed_times.size() > 0 and Time.get_ticks_msec() - last > 2000:
		elapsed_times[0] += 2.0
		last += 1000
	
	print(_bpm())

func _bpm(): 
	var sum = 0.0
	for t in elapsed_times:
		sum += t
	var avg = sum / elapsed_times.size()
	return 60 / avg

func update_heart(heart, hamt):
	if hamt > 0.0:
		heart.frame = int(ceil(hamt)) - 1
