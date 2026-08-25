extends Node3D

#Resources
const PLAYER = preload("uid://5jowdpwvyelk")
@onready var spawner : FusionSpawner = $FusionSpawner

#Variables
var room_id = "0"
var region = "asia"

func _ready():
	#Signals
	Fusion.connected_to_photon.connect(_connected_to_photon)
	Fusion.room_joined.connect(_spawn_player)
	Fusion.connection_failed.connect(_connection_failed)
	
	#Add all the spawnable scenes
	spawner.add_spawnable_scene(PLAYER)
	
	#Connect to photon
	await get_tree().process_frame
	Fusion.connect_to_photon(str(randi_range(0,100000)), region)

func _connected_to_photon():
	Fusion.join_or_create_room(room_id)

func _spawn_player():
	spawner.spawn(PLAYER)

func _connection_failed(err : String):
	if "full" in err.to_lower():
		room_id = str(int(room_id)+1)
	else:
		print(err)
