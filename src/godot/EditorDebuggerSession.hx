/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class cannot be directly instantiated and must be retrieved via an [EditorDebuggerPlugin].
	You can add tabs to the session UI via [method add_session_tab], send messages via [method send_message], and toggle [EngineProfiler]s via [method toggle_profiler].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorDebuggerSession extends godot.RefCounted {
	public function new();
	/**
		Sends the given [param message] to the attached remote instance, optionally passing additionally [param data]. See [EngineDebugger] for how to retrieve those messages.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(85656714)
	@:hash_compatibility([3780025912.])
	@:nativeName("send_message")
	@:argMeta(1, ":default_value"("[]"))
	#if gdscript @:argMeta(1, ":noNullPad"("[]")) #end
	public function send_message(message:String, @:default_value("[]") #if gdscript @:noNullPad("[]") #end ?data:GodotArray):Void;
	/**
		Toggle the given [param profiler] on the attached remote instance, optionally passing additionally [param data]. See [EngineProfiler] for more details.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1198443697)
	@:hash_compatibility([35674246])
	@:nativeName("toggle_profiler")
	@:argMeta(2, ":default_value"("[]"))
	#if gdscript @:argMeta(2, ":noNullPad"("[]")) #end
	public function toggle_profiler(profiler:String, enable:Bool, @:default_value("[]") #if gdscript @:noNullPad("[]") #end ?data:GodotArray):Void;
	/**
		Returns [code]true[/code] if the attached remote instance is currently in the debug loop.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_breaked")
	public function is_breaked():Bool;
	/**
		Returns [code]true[/code] if the attached remote instance can be debugged.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_debuggable")
	public function is_debuggable():Bool;
	/**
		Returns [code]true[/code] if the debug session is currently attached to a remote instance.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_active")
	public function is_active():Bool;
	/**
		Adds the given [param control] to the debug session UI in the debugger bottom panel. The [param control]'s node name will be used as the tab title.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1496901182)
	@:hash_compatibility(null)
	@:nativeName("add_session_tab")
	public function add_session_tab(control:godot.Control):Void;
	/**
		Removes the given [param control] from the debug session UI in the debugger bottom panel.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1496901182)
	@:hash_compatibility(null)
	@:nativeName("remove_session_tab")
	public function remove_session_tab(control:godot.Control):Void;
	/**
		Enables or disables a specific breakpoint based on [param enabled], updating the Editor Breakpoint Panel accordingly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4108344793.)
	@:hash_compatibility(null)
	@:nativeName("set_breakpoint")
	@:argMeta(1, ":meta"("int32"))
	public function set_breakpoint(path:String, @:meta("int32") line:Int, enabled:Bool):Void;
	/**
		Emitted when a remote instance is attached to this session (i.e. the session becomes active).
	**/
	@:signal
	@:nativeName("started")
	public var started : godot.Signal;
	/**
		Emitted when a remote instance is detached from this session (i.e. the session becomes inactive).
	**/
	@:signal
	@:nativeName("stopped")
	public var stopped : godot.Signal;
	/**
		Signal arguments: (can_debug: bool)
		
		Emitted when the attached remote instance enters a break state. If [param can_debug] is [code]true[/code], the remote instance will enter the debug loop.
	**/
	@:signal
	@:nativeName("breaked")
	@:signal_arg(0, "can_debug", "bool")
	public var breaked : godot.Signal;
	/**
		Emitted when the attached remote instance exits a break state.
	**/
	@:signal
	@:nativeName("continued")
	public var continued : godot.Signal;
}