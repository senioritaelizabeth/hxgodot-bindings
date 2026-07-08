/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A Unix Domain Socket (UDS) server. Listens to connections on a socket path and returns a [StreamPeerUDS] when it gets an incoming connection. Unix Domain Sockets provide inter-process communication on the same machine using the filesystem namespace.
	[b]Note:[/b] Unix Domain Sockets are only available on Unix-like systems (Linux, macOS, etc.) and are not supported on Windows.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class UDSServer extends godot.SocketServer {
	public function new();
	/**
		Listens on the socket at [param path]. The socket file will be created at the specified path.
		[b]Note:[/b] The socket file must not already exist at the specified path. You may need to remove any existing socket file before calling this method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("listen")
	public function listen(path:String):godot.Error;
	/**
		If a connection is available, returns a StreamPeerUDS with the connection.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1623851112)
	@:hash_compatibility(null)
	@:nativeName("take_connection")
	public function take_connection():godot.StreamPeerUDS;
}