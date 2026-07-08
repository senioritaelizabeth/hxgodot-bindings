/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[EditorDebuggerPlugin] provides functions related to the editor side of the debugger.
	To interact with the debugger, an instance of this class must be added to the editor via [method EditorPlugin.add_debugger_plugin].
	Once added, the [method _setup_session] callback will be called for every [EditorDebuggerSession] available to the plugin, and when new ones are created (the sessions may be inactive during this stage).
	You can retrieve the available [EditorDebuggerSession]s via [method get_sessions] or get a specific one via [method get_session].
	[codeblocks]
	[gdscript]
	@tool
	extends EditorPlugin
	
	class ExampleEditorDebugger extends EditorDebuggerPlugin:
	
	    func _has_capture(capture):
	        # Return true if you wish to handle messages with the prefix "my_plugin:".
	        return capture == "my_plugin"
	
	    func _capture(message, data, session_id):
	        if message == "my_plugin:ping":
	            get_session(session_id).send_message("my_plugin:echo", data)
	            return true
	        return false
	
	    func _setup_session(session_id):
	        # Add a new tab in the debugger session UI containing a label.
	        var label = Label.new()
	        label.name = "Example plugin" # Will be used as the tab title.
	        label.text = "Example plugin"
	        var session = get_session(session_id)
	        # Listens to the session started and stopped signals.
	        session.started.connect(func (): print("Session started"))
	        session.stopped.connect(func (): print("Session stopped"))
	        session.add_session_tab(label)
	
	var debugger = ExampleEditorDebugger.new()
	
	func _enter_tree():
	    add_debugger_plugin(debugger)
	
	func _exit_tree():
	    remove_debugger_plugin(debugger)
	[/gdscript]
	[/codeblocks]
	To connect on the running game side, use the [EngineDebugger] singleton:
	[codeblocks]
	[gdscript]
	extends Node
	
	func _ready():
	    EngineDebugger.register_message_capture("my_plugin", _capture)
	    EngineDebugger.send_message("my_plugin:ping", ["test"])
	
	func _capture(message, data):
	    # Note that the "my_plugin:" prefix is not used here.
	    if message == "echo":
	        prints("Echo received:", data)
	        return true
	    return false
	[/gdscript]
	[/codeblocks]
	[b]Note:[/b] While the game is running, [method @GlobalScope.print] and similar functions [i]called in the editor[/i] do not print anything, the Output Log prints only game messages.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorDebuggerPlugin extends godot.RefCounted {
	public function new();
	/**
		Override this method to be notified whenever a new [EditorDebuggerSession] is created. Note that the session may be inactive during this stage.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_setup_session")
	@:argMeta(0, ":meta"("int32"))
	public function _setup_session(@:meta("int32") session_id:Int):Void;
	/**
		Override this method to enable receiving messages from the debugger. If [param capture] is "my_message" then messages starting with "my_message:" will be passed to the [method _capture] method.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("_has_capture")
	public function _has_capture(capture:String):Bool;
	/**
		Override this method to process incoming messages. The [param session_id] is the ID of the [EditorDebuggerSession] that received the [param message]. Use [method get_session] to retrieve the session. This method should return [code]true[/code] if the message is recognized.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2607901833.)
	@:hash_compatibility(null)
	@:nativeName("_capture")
	@:argMeta(2, ":meta"("int32"))
	public function _capture(message:String, data:GodotArray, @:meta("int32") session_id:Int):Bool;
	/**
		Override this method to be notified when a breakpoint line has been clicked in the debugger breakpoint panel.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1208513123)
	@:hash_compatibility(null)
	@:nativeName("_goto_script_line")
	@:argMeta(1, ":meta"("int32"))
	public function _goto_script_line(script:godot.Script, @:meta("int32") line:Int):Void;
	/**
		Override this method to be notified when all breakpoints are cleared in the editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_breakpoints_cleared_in_tree")
	public function _breakpoints_cleared_in_tree():Void;
	/**
		Override this method to be notified when a breakpoint is set in the editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2338735218.)
	@:hash_compatibility(null)
	@:nativeName("_breakpoint_set_in_tree")
	@:argMeta(1, ":meta"("int32"))
	public function _breakpoint_set_in_tree(script:godot.Script, @:meta("int32") line:Int, enabled:Bool):Void;
	/**
		Returns the [EditorDebuggerSession] with the given [param id].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3061968499.)
	@:hash_compatibility(null)
	@:nativeName("get_session")
	@:argMeta(0, ":meta"("int32"))
	public function get_session(@:meta("int32") id:Int):godot.EditorDebuggerSession;
	/**
		Returns an array of [EditorDebuggerSession] currently available to this debugger plugin.
		[b]Note:[/b] Sessions in the array may be inactive, check their state via [method EditorDebuggerSession.is_active].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("get_sessions")
	public function get_sessions():GodotArray;
}