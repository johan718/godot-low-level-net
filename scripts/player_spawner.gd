extends Node

const NETWORK_PLAYER = preload("res://scenes/network_player.tscn")

func _ready() -> void:
	NetworkHandler.on_peer_connected.connect(spawn_player)
	ClientNetworkGlobals.handle_local_id_assignment.connect(spawn_player)
	ClientNetworkGlobals.handle_remote_id_assignment.connect(spawn_player)

func spawn_player(id: int) -> void:
	var player = NETWORK_PLAYER.instantiate()
	player.owner_id = id
	player.name = str(id)
	
	# Spawn new players with some crazy random colors.
	player.modulate = Color.from_hsv(fmod(id * 1.3, 5), 0.6, 1.0)
	
	# Initializing the player position with a rough starting position.
	player.position = Vector2(150 + (id - 2) % 5 * 200, 150 + (id - 2) / 5 % 3 * 170)

	call_deferred("add_child", player)
