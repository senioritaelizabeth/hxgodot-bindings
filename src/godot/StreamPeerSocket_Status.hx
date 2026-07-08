/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("StreamPeerSocket.Status") #end @:is_bitfield(false) extern enum StreamPeerSocket_Status {
	/**
		The initial status of the [StreamPeerSocket]. This is also the status after disconnecting.
	**/
	STATUS_NONE();
	/**
		A status representing a [StreamPeerSocket] that is connecting to a host.
	**/
	STATUS_CONNECTING();
	/**
		A status representing a [StreamPeerSocket] that is connected to a host.
	**/
	STATUS_CONNECTED();
	/**
		A status representing a [StreamPeerSocket] in error state.
	**/
	STATUS_ERROR();
}