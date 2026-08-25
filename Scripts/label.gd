extends Label

var time = 600

func _enter_tree(): Fusion.register_broadcast_receiver(self)
func _exit_tree(): Fusion.unregister_broadcast_receiver(self)

# Called when the node enters the scene tree for the first time.
func _ready():
	if not Fusion.is_master_client():
		Fusion.rpc_to(Fusion.TARGET_MASTER,_recieve_data_from_host())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	time -= delta
	
	text = str(time)

@rpc("any_peer")
func _recieve_data_from_host():
	Fusion.rpc_to(Fusion.get_rpc_sender(), _set_time_data)

@rpc("any_peer")
func _set_time_data(_time):
	time = _time
