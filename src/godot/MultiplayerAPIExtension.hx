/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class can be used to extend or replace the default [MultiplayerAPI] implementation via script or extensions.
	The following example extend the default implementation ([SceneMultiplayer]) by logging every RPC being made, and every object being configured for replication.
	[codeblocks]
	[gdscript]
	extends MultiplayerAPIExtension
	class_name LogMultiplayer
	
	# We want to extend the default SceneMultiplayer.
	var base_multiplayer = SceneMultiplayer.new()
	
	func _init():
		# Just passthrough base signals (copied to var to avoid cyclic reference)
		var cts = connected_to_server
		var cf = connection_failed
		var sd = server_disconnected
		var pc = peer_connected
		var pd = peer_disconnected
		base_multiplayer.connected_to_server.connect(func(): cts.emit())
		base_multiplayer.connection_failed.connect(func(): cf.emit())
		base_multiplayer.server_disconnected.connect(func(): sd.emit())
		base_multiplayer.peer_connected.connect(func(id): pc.emit(id))
		base_multiplayer.peer_disconnected.connect(func(id): pd.emit(id))
	
	func _poll():
		return base_multiplayer.poll()
	
	# Log RPC being made and forward it to the default multiplayer.
	func _rpc(peer: int, object: Object, method: StringName, args: Array) -> Error:
		print("Got RPC for %d: %s::%s(%s)" % [peer, object, method, args])
		return base_multiplayer.rpc(peer, object, method, args)
	
	# Log configuration add. E.g. root path (nullptr, NodePath), replication (Node, Spawner|Synchronizer), custom.
	func _object_configuration_add(object, config: Variant) -> Error:
		if config is MultiplayerSynchronizer:
			print("Adding synchronization configuration for %s. Synchronizer: %s" % [object, config])
		elif config is MultiplayerSpawner:
			print("Adding node %s to the spawn list. Spawner: %s" % [object, config])
		return base_multiplayer.object_configuration_add(object, config)
	
	# Log configuration remove. E.g. root path (nullptr, NodePath), replication (Node, Spawner|Synchronizer), custom.
	func _object_configuration_remove(object, config: Variant) -> Error:
		if config is MultiplayerSynchronizer:
			print("Removing synchronization configuration for %s. Synchronizer: %s" % [object, config])
		elif config is MultiplayerSpawner:
			print("Removing node %s from the spawn list. Spawner: %s" % [object, config])
		return base_multiplayer.object_configuration_remove(object, config)
	
	# These can be optional, but in our case we want to extend SceneMultiplayer, so forward everything.
	func _set_multiplayer_peer(p_peer: MultiplayerPeer):
		base_multiplayer.multiplayer_peer = p_peer
	
	func _get_multiplayer_peer() -> MultiplayerPeer:
		return base_multiplayer.multiplayer_peer
	
	func _get_unique_id() -> int:
		return base_multiplayer.get_unique_id()
	
	func _get_remote_sender_id() -> int:
		return base_multiplayer.get_remote_sender_id()
	
	func _get_peer_ids() -> PackedInt32Array:
		return base_multiplayer.get_peers()
	[/gdscript]
	[/codeblocks]
	Then in your main scene or in an autoload call [method SceneTree.set_multiplayer] to start using your custom [MultiplayerAPI]:
	[codeblocks]
	[gdscript]
	# autoload.gd
	func _enter_tree():
		# Sets our custom multiplayer as the main one in SceneTree.
		get_tree().set_multiplayer(LogMultiplayer.new())
	[/gdscript]
	[/codeblocks]
	Native extensions can alternatively use the [method MultiplayerAPI.set_default_interface] method during initialization to configure themselves as the default implementation.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class MultiplayerAPIExtension extends godot.MultiplayerAPI {
	public function new();
	/**
		Callback for [method MultiplayerAPI.poll].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("_poll")
	public function _poll():godot.Error;
	/**
		Called when the [member MultiplayerAPI.multiplayer_peer] is set.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3694835298.)
	@:hash_compatibility(null)
	@:nativeName("_set_multiplayer_peer")
	public function _set_multiplayer_peer(multiplayer_peer:godot.MultiplayerPeer):Void;
	/**
		Called when the [member MultiplayerAPI.multiplayer_peer] is retrieved.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3223692825.)
	@:hash_compatibility(null)
	@:nativeName("_get_multiplayer_peer")
	public function _get_multiplayer_peer():godot.MultiplayerPeer;
	/**
		Callback for [method MultiplayerAPI.get_unique_id].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("_get_unique_id")
	public function _get_unique_id():Int;
	/**
		Callback for [method MultiplayerAPI.get_peers].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("_get_peer_ids")
	public function _get_peer_ids():godot.PackedInt32Array;
	/**
		Callback for [method MultiplayerAPI.rpc].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3673574758.)
	@:hash_compatibility(null)
	@:nativeName("_rpc")
	@:argMeta(0, ":meta"("int32"))
	public function _rpc(@:meta("int32") peer:Int, object:godot.Object, method:godot.StringName, args:GodotArray):godot.Error;
	/**
		Callback for [method MultiplayerAPI.get_remote_sender_id].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("_get_remote_sender_id")
	public function _get_remote_sender_id():Int;
	/**
		Callback for [method MultiplayerAPI.object_configuration_add].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1171879464)
	@:hash_compatibility(null)
	@:nativeName("_object_configuration_add")
	public function _object_configuration_add(object:godot.Object, configuration:Dynamic):godot.Error;
	/**
		Callback for [method MultiplayerAPI.object_configuration_remove].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1171879464)
	@:hash_compatibility(null)
	@:nativeName("_object_configuration_remove")
	public function _object_configuration_remove(object:godot.Object, configuration:Dynamic):godot.Error;
}