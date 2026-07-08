/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[EditorUndoRedoManager] is a manager for [UndoRedo] objects associated with edited scenes. Each scene has its own undo history and [EditorUndoRedoManager] ensures that each action performed in the editor gets associated with a proper scene. For actions not related to scenes ([ProjectSettings] edits, external resources, etc.), a separate global history is used.
	The usage is mostly the same as [UndoRedo]. You create and commit actions and the manager automatically decides under-the-hood what scenes it belongs to. The scene is deduced based on the first operation in an action, using the object from the operation. The rules are as follows:
	- If the object is a [Node], use the currently edited scene;
	- If the object is a built-in resource, use the scene from its path;
	- If the object is external resource or anything else, use global history.
	This guessing can sometimes yield false results, so you can provide a custom context object when creating an action.
	[EditorUndoRedoManager] is intended to be used by Godot editor plugins. You can obtain it using [method EditorPlugin.get_undo_redo]. For non-editor uses or plugins that don't need to integrate with the editor's undo history, use [UndoRedo] instead.
	The manager's API is mostly the same as in [UndoRedo], so you can refer to its documentation for more examples. The main difference is that [EditorUndoRedoManager] uses object + method name for actions, instead of [Callable].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("editor") @:is_resource(false) @:is_node(false) extern class EditorUndoRedoManager extends godot.Object {
	public function new();
	/**
		Create a new action. After this is called, do all your calls to [method add_do_method], [method add_undo_method], [method add_do_property], and [method add_undo_property], then commit the action with [method commit_action].
		The way actions are merged is dictated by the [param merge_mode] argument.
		If [param custom_context] object is provided, it will be used for deducing target history (instead of using the first operation).
		The way undo operation are ordered in actions is dictated by [param backward_undo_ops]. When [param backward_undo_ops] is [code]false[/code] undo option are ordered in the same order they were added. Which means the first operation to be added will be the first to be undone.
		If [param mark_unsaved] is [code]false[/code], the action will not mark the history as unsaved. This is useful for example for actions that change a selection, or a setting that will be saved automatically. Otherwise, this should be left to [code]true[/code] if the action requires saving by the user or if it can cause data loss when left unsaved.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(796197507)
	@:hash_compatibility([2107025470, 3577985681.])
	@:nativeName("create_action")
	@:argMeta(1, ":default_value"("UndoRedo.MergeMode.MERGE_DISABLE"))
	#if gdscript @:argMeta(1, ":noNullPad"("UndoRedo.MergeMode.MERGE_DISABLE")) #end
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	@:argMeta(4, ":default_value"("true"))
	#if gdscript @:argMeta(4, ":noNullPad"("true")) #end
	public function create_action(name:String, @:default_value("UndoRedo.MergeMode.MERGE_DISABLE") #if gdscript @:noNullPad("UndoRedo.MergeMode.MERGE_DISABLE") #end merge_mode:godot.UndoRedo_MergeMode = godot.UndoRedo_MergeMode.MERGE_DISABLE, @:default_value("null") #if gdscript @:noNullPad("null") #end custom_context:godot.Object = null, @:default_value("false") #if gdscript @:noNullPad("false") #end backward_undo_ops:Bool = false, @:default_value("true") #if gdscript @:noNullPad("true") #end mark_unsaved:Bool = true):Void;
	/**
		Commits the action. If [param execute] is [code]true[/code] (default), all "do" methods/properties are called/set when this function is called.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3216645846.)
	@:hash_compatibility(null)
	@:nativeName("commit_action")
	@:argMeta(0, ":default_value"("true"))
	#if gdscript @:argMeta(0, ":noNullPad"("true")) #end
	public function commit_action(@:default_value("true") #if gdscript @:noNullPad("true") #end execute:Bool = true):Void;
	/**
		Returns [code]true[/code] if the [EditorUndoRedoManager] is currently committing the action, i.e. running its "do" method or property change (see [method commit_action]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_committing_action")
	public function is_committing_action():Bool;
	/**
		Forces the next operation (e.g. [method add_do_method]) to use the action's history rather than guessing it from the object. This is sometimes needed when a history can't be correctly determined, like for a nested resource that doesn't have a path yet.
		This method should only be used when absolutely necessary, otherwise it might cause invalid history state. For most of complex cases, the [code]custom_context[/code] parameter of [method create_action] is sufficient.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("force_fixed_history")
	public function force_fixed_history():Void;
	/**
		Register a method that will be called when the action is committed (i.e. the "do" action).
		If this is the first operation, the [param object] will be used to deduce target undo history.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(true)
	@:is_virtual(false)
	@:hash(1517810467)
	@:hash_compatibility(null)
	@:nativeName("add_do_method")
	public function add_do_method(object:godot.Object, method:godot.StringName):Void;
	/**
		Register a method that will be called when the action is undone (i.e. the "undo" action).
		If this is the first operation, the [param object] will be used to deduce target undo history.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(true)
	@:is_virtual(false)
	@:hash(1517810467)
	@:hash_compatibility(null)
	@:nativeName("add_undo_method")
	public function add_undo_method(object:godot.Object, method:godot.StringName):Void;
	/**
		Register a property value change for "do".
		If this is the first operation, the [param object] will be used to deduce target undo history.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1017172818)
	@:hash_compatibility(null)
	@:nativeName("add_do_property")
	public function add_do_property(object:godot.Object, property:godot.StringName, value:Dynamic):Void;
	/**
		Register a property value change for "undo".
		If this is the first operation, the [param object] will be used to deduce target undo history.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1017172818)
	@:hash_compatibility(null)
	@:nativeName("add_undo_property")
	public function add_undo_property(object:godot.Object, property:godot.StringName, value:Dynamic):Void;
	/**
		Register a reference for "do" that will be erased if the "do" history is lost. This is useful mostly for new nodes created for the "do" call. Do not use for resources.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3975164845.)
	@:hash_compatibility(null)
	@:nativeName("add_do_reference")
	public function add_do_reference(object:godot.Object):Void;
	/**
		Register a reference for "undo" that will be erased if the "undo" history is lost. This is useful mostly for nodes removed with the "do" call (not the "undo" call!).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3975164845.)
	@:hash_compatibility(null)
	@:nativeName("add_undo_reference")
	public function add_undo_reference(object:godot.Object):Void;
	/**
		Returns the history ID deduced from the given [param object]. It can be used with [method get_history_undo_redo].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1107568780)
	@:hash_compatibility(null)
	@:nativeName("get_object_history_id")
	public function get_object_history_id(object:godot.Object):Int;
	/**
		Returns the [UndoRedo] object associated with the given history [param id].
		[param id] above [code]0[/code] are mapped to the opened scene tabs (but it doesn't match their order). [param id] of [code]0[/code] or lower have special meaning (see [enum SpecialHistory]).
		Best used with [method get_object_history_id]. This method is only provided in case you need some more advanced methods of [UndoRedo] (but keep in mind that directly operating on the [UndoRedo] object might affect editor's stability).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2417974513.)
	@:hash_compatibility(null)
	@:nativeName("get_history_undo_redo")
	@:argMeta(0, ":meta"("int32"))
	public function get_history_undo_redo(@:meta("int32") id:Int):godot.UndoRedo;
	/**
		Clears the given undo history. You can clear history for a specific scene, global history, or for all histories at once (except [constant REMOTE_HISTORY]) if [param id] is [constant INVALID_HISTORY].
		If [param increase_version] is [code]true[/code], the undo history version will be increased, marking it as unsaved. Useful for operations that modify the scene, but don't support undo.
		[codeblock]
		var scene_root = EditorInterface.get_edited_scene_root()
		var undo_redo = EditorInterface.get_editor_undo_redo()
		undo_redo.clear_history(undo_redo.get_object_history_id(scene_root))
		[/codeblock]
		[b]Note:[/b] If you want to mark an edited scene as unsaved without clearing its history, use [method EditorInterface.mark_scene_as_unsaved] instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2020603371)
	@:hash_compatibility(null)
	@:nativeName("clear_history")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-99"))
	#if gdscript @:argMeta(0, ":noNullPad"("-99")) #end
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function clear_history(@:meta("int32") @:default_value("-99") #if gdscript @:noNullPad("-99") #end id:Int = -99, @:default_value("true") #if gdscript @:noNullPad("true") #end increase_version:Bool = true):Void;
	/**
		Emitted when the list of actions in any history has changed, either when an action is committed or a history is cleared.
	**/
	@:signal
	@:nativeName("history_changed")
	public var history_changed : godot.Signal;
	/**
		Emitted when the version of any history has changed as a result of undo or redo call.
	**/
	@:signal
	@:nativeName("version_changed")
	public var version_changed : godot.Signal;
}