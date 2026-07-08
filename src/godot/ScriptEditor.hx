/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Godot editor's script editor.
	[b]Note:[/b] This class shouldn't be instantiated directly. Instead, access the singleton using [method EditorInterface.get_script_editor].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class ScriptEditor extends godot.PanelContainer {
	public function new();
	/**
		Returns the [ScriptEditorBase] object that the user is currently editing.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1906266726)
	@:hash_compatibility(null)
	@:nativeName("get_current_editor")
	public function get_current_editor():godot.ScriptEditorBase;
	/**
		Returns an array with all [ScriptEditorBase] objects which are currently open in editor.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_open_script_editors")
	public function get_open_script_editors():Array<godot.ScriptEditorBase>;
	/**
		Returns array of breakpoints.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("get_breakpoints")
	public function get_breakpoints():godot.PackedStringArray;
	/**
		Registers the [EditorSyntaxHighlighter] to the editor, the [EditorSyntaxHighlighter] will be available on all open scripts.
		[b]Note:[/b] Does not apply to scripts that are already opened.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1092774468)
	@:hash_compatibility(null)
	@:nativeName("register_syntax_highlighter")
	public function register_syntax_highlighter(syntax_highlighter:godot.EditorSyntaxHighlighter):Void;
	/**
		Unregisters the [EditorSyntaxHighlighter] from the editor.
		[b]Note:[/b] The [EditorSyntaxHighlighter] will still be applied to scripts that are already opened.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1092774468)
	@:hash_compatibility(null)
	@:nativeName("unregister_syntax_highlighter")
	public function unregister_syntax_highlighter(syntax_highlighter:godot.EditorSyntaxHighlighter):Void;
	/**
		Goes to the specified line in the current script.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("goto_line")
	@:argMeta(0, ":meta"("int32"))
	public function goto_line(@:meta("int32") line_number:Int):Void;
	/**
		Returns a [Script] that is currently active in editor.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2146468882)
	@:hash_compatibility(null)
	@:nativeName("get_current_script")
	public function get_current_script():godot.Script;
	/**
		Returns an array with all [Script] objects which are currently open in editor.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_open_scripts")
	public function get_open_scripts():Array<godot.Script>;
	/**
		Opens the script create dialog. The script will extend [param base_name]. The file extension can be omitted from [param base_path]. It will be added based on the selected scripting language.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3186203200.)
	@:hash_compatibility(null)
	@:nativeName("open_script_create_dialog")
	public function open_script_create_dialog(base_name:String, base_path:String):Void;
	/**
		Reloads all currently opened files. This should be used when opened files are changed outside of the script editor. The user may be prompted to resolve file conflicts, see [member EditorSettings.text_editor/behavior/files/auto_reload_scripts_on_external_change].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("reload_open_files")
	public function reload_open_files():Void;
	/**
		Opens help for the given topic. The [param topic] is an encoded string that controls which class, method, constant, signal, annotation, property, or theme item should be focused.
		The supported [param topic] formats include [code]class_name:class[/code], [code]class_method:class:method[/code], [code]class_constant:class:constant[/code], [code]class_signal:class:signal[/code], [code]class_annotation:class:@annotation[/code], [code]class_property:class:property[/code], and [code]class_theme_item:class:item[/code], where [code]class[/code] is the class name, [code]method[/code] is the method name, [code]constant[/code] is the constant name, [code]signal[/code] is the signal name, [code]annotation[/code] is the annotation name, [code]property[/code] is the property name, and [code]item[/code] is the theme item.
		[codeblock]
		# Shows help for the Node class.
		class_name:Node
		# Shows help for the global min function.
		# Global objects are accessible in the `@GlobalScope` namespace, shown here.
		class_method:@GlobalScope:min
		# Shows help for get_viewport in the Node class.
		class_method:Node:get_viewport
		# Shows help for the Input constant MOUSE_BUTTON_MIDDLE.
		class_constant:Input:MOUSE_BUTTON_MIDDLE
		# Shows help for the BaseButton signal pressed.
		class_signal:BaseButton:pressed
		# Shows help for the CanvasItem property visible.
		class_property:CanvasItem:visible
		# Shows help for the GDScript annotation export.
		# Annotations should be prefixed with the `@` symbol in the descriptor, as shown here.
		class_annotation:@GDScript:@export
		# Shows help for the GraphNode theme item named panel_selected.
		class_theme_item:GraphNode:panel_selected
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("goto_help")
	public function goto_help(topic:String):Void;
	/**
		Updates the documentation for the given [param script].
		[b]Note:[/b] This should be called whenever the script is changed to keep the open documentation state up to date.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3657522847.)
	@:hash_compatibility(null)
	@:nativeName("update_docs_from_script")
	public function update_docs_from_script(script:godot.Script):Void;
	/**
		Removes the documentation for the given [param script].
		[b]Note:[/b] This should be called whenever the script is changed to keep the open documentation state up to date.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3657522847.)
	@:hash_compatibility(null)
	@:nativeName("clear_docs_from_script")
	public function clear_docs_from_script(script:godot.Script):Void;
	/**
		Returns an array of file paths of scripts with unsaved changes open in the editor.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_unsaved_files")
	public function get_unsaved_files():godot.PackedStringArray;
	/**
		Saves all open scripts.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("save_all_scripts")
	public function save_all_scripts():Void;
	/**
		Closes the file at the given [param path], discarding any unsaved changes.
		Returns [constant OK] on success or [constant ERR_FILE_NOT_FOUND] if the file is not found.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("close_file")
	public function close_file(path:String):godot.Error;
	/**
		Signal arguments: (script: Script)
		
		Emitted when user changed active script. Argument is a freshly activated [Script].
	**/
	@:signal
	@:nativeName("editor_script_changed")
	@:signal_arg(0, "script", "Script")
	public var editor_script_changed : godot.Signal;
	/**
		Signal arguments: (script: Script)
		
		Emitted when editor is about to close the active script. Argument is a [Script] that is going to be closed.
	**/
	@:signal
	@:nativeName("script_close")
	@:signal_arg(0, "script", "Script")
	public var script_close : godot.Signal;
}