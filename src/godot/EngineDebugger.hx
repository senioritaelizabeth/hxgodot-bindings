/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[EngineDebugger] handles the communication between the editor and the running game. It is active in the running game. Messages can be sent/received through it. It also manages the profilers.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class EngineDebugger extends godot.Object {
	/**
		Returns [code]true[/code] if the debugger is active otherwise [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_active")
	public static function is_active():Bool;
	/**
		Registers a profiler with the given [param name]. See [EngineProfiler] for more information.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3651669560.)
	@:hash_compatibility(null)
	@:nativeName("register_profiler")
	public static function register_profiler(name:godot.StringName, profiler:godot.EngineProfiler):Void;
	/**
		Unregisters a profiler with given [param name].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("unregister_profiler")
	public static function unregister_profiler(name:godot.StringName):Void;
	/**
		Returns [code]true[/code] if a profiler with the given name is present and active otherwise [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2041966384)
	@:hash_compatibility(null)
	@:nativeName("is_profiling")
	public static function is_profiling(name:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if a profiler with the given name is present otherwise [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2041966384)
	@:hash_compatibility(null)
	@:nativeName("has_profiler")
	public static function has_profiler(name:godot.StringName):Bool;
	/**
		Calls the [code]add[/code] callable of the profiler with given [param name] and [param data].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1895267858)
	@:hash_compatibility(null)
	@:nativeName("profiler_add_frame_data")
	public static function profiler_add_frame_data(name:godot.StringName, data:GodotArray):Void;
	/**
		Calls the [code]toggle[/code] callable of the profiler with given [param name] and [param arguments]. Enables/Disables the same profiler depending on [param enable] argument.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3192561009.)
	@:hash_compatibility([438160728])
	@:nativeName("profiler_enable")
	@:argMeta(2, ":default_value"("[]"))
	#if gdscript @:argMeta(2, ":noNullPad"("[]")) #end
	public static function profiler_enable(name:godot.StringName, enable:Bool, @:default_value("[]") #if gdscript @:noNullPad("[]") #end ?arguments:GodotArray):Void;
	/**
		Registers a message capture with given [param name]. If [param name] is "my_message" then messages starting with "my_message:" will be called with the given callable.
		The callable must accept a message string and a data array as argument. The callable should return [code]true[/code] if the message is recognized.
		[b]Note:[/b] The callable will receive the message with the prefix stripped, unlike [method EditorDebuggerPlugin._capture]. See the [EditorDebuggerPlugin] description for an example.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1874754934)
	@:hash_compatibility(null)
	@:nativeName("register_message_capture")
	public static function register_message_capture(name:godot.StringName, callable:godot.Callable):Void;
	/**
		Unregisters the message capture with given [param name].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("unregister_message_capture")
	public static function unregister_message_capture(name:godot.StringName):Void;
	/**
		Returns [code]true[/code] if a capture with the given name is present otherwise [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2041966384)
	@:hash_compatibility(null)
	@:nativeName("has_capture")
	public static function has_capture(name:godot.StringName):Bool;
	/**
		Forces a processing loop of debugger events. The purpose of this method is just processing events every now and then when the script might get too busy, so that bugs like infinite loops can be caught.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("line_poll")
	public static function line_poll():Void;
	/**
		Sends a message with given [param message] and [param data] array.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1209351045)
	@:hash_compatibility(null)
	@:nativeName("send_message")
	public static function send_message(message:String, data:GodotArray):Void;
	/**
		Starts a debug break in script execution, optionally specifying whether the program can continue based on [param can_continue] and whether the break was due to a breakpoint.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2751962654.)
	@:hash_compatibility(null)
	@:nativeName("debug")
	@:argMeta(0, ":default_value"("true"))
	#if gdscript @:argMeta(0, ":noNullPad"("true")) #end
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function debug(@:default_value("true") #if gdscript @:noNullPad("true") #end can_continue:Bool = true, @:default_value("false") #if gdscript @:noNullPad("false") #end is_error_breakpoint:Bool = false):Void;
	/**
		Starts a debug break in script execution, optionally specifying whether the program can continue based on [param can_continue] and whether the break was due to a breakpoint.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2442343672.)
	@:hash_compatibility(null)
	@:nativeName("script_debug")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function script_debug(language:godot.ScriptLanguage, @:default_value("true") #if gdscript @:noNullPad("true") #end can_continue:Bool = true, @:default_value("false") #if gdscript @:noNullPad("false") #end is_error_breakpoint:Bool = false):Void;
	/**
		Sets the current debugging lines that remain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_lines_left")
	@:argMeta(0, ":meta"("int32"))
	public static function set_lines_left(@:meta("int32") lines:Int):Void;
	/**
		Returns the number of lines that remain.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_lines_left")
	public static function get_lines_left():Int;
	/**
		Sets the current debugging depth.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_depth")
	@:argMeta(0, ":meta"("int32"))
	public static function set_depth(@:meta("int32") depth:Int):Void;
	/**
		Returns the current debug depth.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_depth")
	public static function get_depth():Int;
	/**
		Returns [code]true[/code] if the given [param source] and [param line] represent an existing breakpoint.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(921227809)
	@:hash_compatibility(null)
	@:nativeName("is_breakpoint")
	@:argMeta(0, ":meta"("int32"))
	public static function is_breakpoint(@:meta("int32") line:Int, source:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if the debugger is skipping breakpoints otherwise [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_skipping_breakpoints")
	public static function is_skipping_breakpoints():Bool;
	/**
		Inserts a new breakpoint with the given [param source] and [param line].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3780747571.)
	@:hash_compatibility(null)
	@:nativeName("insert_breakpoint")
	@:argMeta(0, ":meta"("int32"))
	public static function insert_breakpoint(@:meta("int32") line:Int, source:godot.StringName):Void;
	/**
		Removes a breakpoint with the given [param source] and [param line].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3780747571.)
	@:hash_compatibility(null)
	@:nativeName("remove_breakpoint")
	@:argMeta(0, ":meta"("int32"))
	public static function remove_breakpoint(@:meta("int32") line:Int, source:godot.StringName):Void;
	/**
		Clears all breakpoints.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_breakpoints")
	public static function clear_breakpoints():Void;
}