/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[ScriptBacktrace] holds an already captured backtrace of a specific script language, such as GDScript or C#, which are captured using [method Engine.capture_script_backtraces].
	See [member ProjectSettings.debug/settings/gdscript/always_track_call_stacks] and [member ProjectSettings.debug/settings/gdscript/always_track_local_variables] for ways of controlling the contents of this class.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class ScriptBacktrace extends godot.RefCounted {
	public function new();
	/**
		Returns the name of the script language that this backtrace was captured from.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_language_name")
	public function get_language_name():String;
	/**
		Returns [code]true[/code] if the backtrace has no stack frames.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_empty")
	public function is_empty():Bool;
	/**
		Returns the number of stack frames in the backtrace.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_frame_count")
	public function get_frame_count():Int;
	/**
		Returns the name of the function called at the stack frame at the specified index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_frame_function")
	@:argMeta(0, ":meta"("int32"))
	public function get_frame_function(@:meta("int32") index:Int):String;
	/**
		Returns the file name of the call site represented by the stack frame at the specified index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_frame_file")
	@:argMeta(0, ":meta"("int32"))
	public function get_frame_file(@:meta("int32") index:Int):String;
	/**
		Returns the line number of the call site represented by the stack frame at the specified index.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_frame_line")
	@:argMeta(0, ":meta"("int32"))
	public function get_frame_line(@:meta("int32") index:Int):Int;
	/**
		Returns the number of global variables (e.g. autoload singletons) in the backtrace.
		[b]Note:[/b] This will be non-zero only if the [code]include_variables[/code] parameter was [code]true[/code] when capturing the backtrace with [method Engine.capture_script_backtraces].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_global_variable_count")
	public function get_global_variable_count():Int;
	/**
		Returns the name of the global variable at the specified index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_global_variable_name")
	@:argMeta(0, ":meta"("int32"))
	public function get_global_variable_name(@:meta("int32") variable_index:Int):String;
	/**
		Returns the value of the global variable at the specified index.
		[b]Warning:[/b] With GDScript backtraces, the returned [Variant] will be the variable's actual value, including any object references. This means that storing the returned [Variant] will prevent any such object from being deallocated, so it's generally recommended not to do so.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4227898402.)
	@:hash_compatibility(null)
	@:nativeName("get_global_variable_value")
	@:argMeta(0, ":meta"("int32"))
	public function get_global_variable_value(@:meta("int32") variable_index:Int):Dynamic;
	/**
		Returns the number of local variables in the stack frame at the specified index.
		[b]Note:[/b] This will be non-zero only if the [code]include_variables[/code] parameter was [code]true[/code] when capturing the backtrace with [method Engine.capture_script_backtraces].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_local_variable_count")
	@:argMeta(0, ":meta"("int32"))
	public function get_local_variable_count(@:meta("int32") frame_index:Int):Int;
	/**
		Returns the name of the local variable at the specified [param variable_index] in the stack frame at the specified [param frame_index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1391810591)
	@:hash_compatibility(null)
	@:nativeName("get_local_variable_name")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_local_variable_name(@:meta("int32") frame_index:Int, @:meta("int32") variable_index:Int):String;
	/**
		Returns the value of the local variable at the specified [param variable_index] in the stack frame at the specified [param frame_index].
		[b]Warning:[/b] With GDScript backtraces, the returned [Variant] will be the variable's actual value, including any object references. This means that storing the returned [Variant] will prevent any such object from being deallocated, so it's generally recommended not to do so.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(678354945)
	@:hash_compatibility(null)
	@:nativeName("get_local_variable_value")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_local_variable_value(@:meta("int32") frame_index:Int, @:meta("int32") variable_index:Int):Dynamic;
	/**
		Returns the number of member variables in the stack frame at the specified index.
		[b]Note:[/b] This will be non-zero only if the [code]include_variables[/code] parameter was [code]true[/code] when capturing the backtrace with [method Engine.capture_script_backtraces].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_member_variable_count")
	@:argMeta(0, ":meta"("int32"))
	public function get_member_variable_count(@:meta("int32") frame_index:Int):Int;
	/**
		Returns the name of the member variable at the specified [param variable_index] in the stack frame at the specified [param frame_index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1391810591)
	@:hash_compatibility(null)
	@:nativeName("get_member_variable_name")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_member_variable_name(@:meta("int32") frame_index:Int, @:meta("int32") variable_index:Int):String;
	/**
		Returns the value of the member variable at the specified [param variable_index] in the stack frame at the specified [param frame_index].
		[b]Warning:[/b] With GDScript backtraces, the returned [Variant] will be the variable's actual value, including any object references. This means that storing the returned [Variant] will prevent any such object from being deallocated, so it's generally recommended not to do so.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(678354945)
	@:hash_compatibility(null)
	@:nativeName("get_member_variable_value")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_member_variable_value(@:meta("int32") frame_index:Int, @:meta("int32") variable_index:Int):Dynamic;
	/**
		Converts the backtrace to a [String], where the entire string will be indented by [param indent_all] number of spaces, and the individual stack frames will be additionally indented by [param indent_frames] number of spaces.
		[b]Note:[/b] Calling [method Object.to_string] on a [ScriptBacktrace] will produce the same output as calling [method format] with all parameters left at their default values.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3464456933.)
	@:hash_compatibility(null)
	@:nativeName("format")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("4"))
	#if gdscript @:argMeta(1, ":noNullPad"("4")) #end
	public function format(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end indent_all:Int = 0, @:meta("int32") @:default_value("4") #if gdscript @:noNullPad("4") #end indent_frames:Int = 4):String;
}