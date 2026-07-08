/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	StreamPeerSocket is an abstract base class that defines common behavior for socket-based streams.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("core") @:is_resource(true) @:is_node(false) extern class StreamPeerSocket extends godot.StreamPeer {
	public function new();
	/**
		Polls the socket, updating its state. See [method get_status].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("poll")
	public function poll():godot.Error;
	/**
		Returns the status of the connection.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1156122502)
	@:hash_compatibility([859471121])
	@:nativeName("get_status")
	public function get_status():godot.StreamPeerSocket_Status;
	/**
		Disconnects from host.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("disconnect_from_host")
	public function disconnect_from_host():Void;
}