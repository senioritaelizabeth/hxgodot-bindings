/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base editor for editing scripts in the [ScriptEditor]. This does not include documentation items.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class ScriptEditorBase extends godot.VBoxContainer {
	public function new();
	/**
		Returns the underlying [Control] used for editing scripts. For text scripts, this is a [CodeEdit].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2783021301.)
	@:hash_compatibility(null)
	@:nativeName("get_base_editor")
	public function get_base_editor():godot.Control;
	/**
		Adds an [EditorSyntaxHighlighter] to the open script.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1092774468)
	@:hash_compatibility(null)
	@:nativeName("add_syntax_highlighter")
	public function add_syntax_highlighter(highlighter:godot.EditorSyntaxHighlighter):Void;
	/**
		Emitted after script validation or when the edited resource has changed.
	**/
	@:signal
	@:nativeName("name_changed")
	public var name_changed : godot.Signal;
	/**
		Emitted after script validation.
	**/
	@:signal
	@:nativeName("edited_script_changed")
	public var edited_script_changed : godot.Signal;
	/**
		Signal arguments: (topic: String)
		
		Emitted when the user requests contextual help.
	**/
	@:signal
	@:nativeName("request_help")
	@:signal_arg(0, "topic", "String")
	public var request_help : godot.Signal;
	/**
		Signal arguments: (script: Object, line: int)
		
		Emitted when the user requests to view a specific line of a script, similar to [signal go_to_method].
	**/
	@:signal
	@:nativeName("request_open_script_at_line")
	@:signal_arg(0, "script", "Object")
	@:signal_arg(1, "line", "int")
	public var request_open_script_at_line : godot.Signal;
	/**
		Emitted when the user contextual goto and the item is in the same script.
	**/
	@:signal
	@:nativeName("request_save_history")
	public var request_save_history : godot.Signal;
	/**
		Signal arguments: (state: Dictionary)
		
		Emitted when the user changes current script or moves caret by 10 or more columns within the same script.
	**/
	@:signal
	@:nativeName("request_save_previous_state")
	@:signal_arg(0, "state", "Dictionary")
	public var request_save_previous_state : godot.Signal;
	/**
		Signal arguments: (what: String)
		
		Emitted when the user requests a specific documentation page.
	**/
	@:signal
	@:nativeName("go_to_help")
	@:signal_arg(0, "what", "String")
	public var go_to_help : godot.Signal;
	/**
		Signal arguments: (text: String)
		
		Emitted when the user request to search text in the file system.
	**/
	@:signal
	@:nativeName("search_in_files_requested")
	@:signal_arg(0, "text", "String")
	public var search_in_files_requested : godot.Signal;
	/**
		Signal arguments: (text: String)
		
		Emitted when the user request to find and replace text in the file system.
	**/
	@:signal
	@:nativeName("replace_in_files_requested")
	@:signal_arg(0, "text", "String")
	public var replace_in_files_requested : godot.Signal;
	/**
		Signal arguments: (script: Object, method: String)
		
		Emitted when the user requests to view a specific method of a script, similar to [signal request_open_script_at_line].
	**/
	@:signal
	@:nativeName("go_to_method")
	@:signal_arg(0, "script", "Object")
	@:signal_arg(1, "method", "String")
	public var go_to_method : godot.Signal;
}