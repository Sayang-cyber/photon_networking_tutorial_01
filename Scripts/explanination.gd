extends CSGBox3D

var args

func _enter_tree():
	Fusion.register_broadcast_receiver(self)

func _exit_tree():
	Fusion.unregister_broadcast_receiver(self)

# Called when the node enters the scene tree for the first time.
func _ready():
	_fire_gun(args)


func _fire_gun(args):
	#logic here
	
	Fusion.rpc(_sync_fire_gun, args, args)
	

@rpc("call_remote", "any_peer")
func _sync_fire_gun(dir, instance_name):
	#instanciate a dummy bullet here
	pass

@rpc("any_peer")
func _recieve_damage(amount, killers_peer_id):
	pass

#Bullet script
func _hit_something(body):
	var amount = 5
	if body is CharacterBody3D:
		Fusion.rpc_to(Fusion.TARGET_OWNER, body._recieve_damage, amount)
	else :
		if body is StaticBody3D:
			pass
