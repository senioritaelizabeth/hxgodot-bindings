/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("EditorContextMenuPlugin.ContextMenuSlot") #end @:is_bitfield(false) extern enum EditorContextMenuPlugin_ContextMenuSlot {
	/**
		Context menu of Scene dock. [method _popup_menu] will be called with a list of paths to currently selected nodes, while option callback will receive the list of currently selected nodes.
	**/
	CONTEXT_SLOT_SCENE_TREE();
	/**
		Context menu of FileSystem dock. [method _popup_menu] and option callback will be called with list of paths of the currently selected files.
	**/
	CONTEXT_SLOT_FILESYSTEM();
	/**
		Context menu of Script editor's script tabs. [method _popup_menu] will be called with the path to the currently edited script, while option callback will receive reference to that script.
	**/
	CONTEXT_SLOT_SCRIPT_EDITOR();
	/**
		The "Create..." submenu of FileSystem dock's context menu, or the "New" section of the main context menu when empty space is clicked. [method _popup_menu] and option callback will be called with the path of the currently selected folder. When clicking the empty space, the list of paths for popup method will be empty.
		[codeblock]
		func _popup_menu(paths):
		    if paths.is_empty():
		        add_context_menu_item("New Image File...", create_image)
		    else:
		        add_context_menu_item("Image File...", create_image)
		[/codeblock]
	**/
	CONTEXT_SLOT_FILESYSTEM_CREATE();
	/**
		Context menu of Script editor's code editor. [method _popup_menu] will be called with the path to the [CodeEdit] node. You can fetch it using this code:
		[codeblock]
		func _popup_menu(paths):
			var code_edit = Engine.get_main_loop().root.get_node(paths[0]);
		[/codeblock]
		The option callback will receive reference to that node. You can use [CodeEdit] methods to perform symbol lookups etc.
	**/
	CONTEXT_SLOT_SCRIPT_EDITOR_CODE();
	/**
		Context menu of scene tabs. [method _popup_menu] will be called with the path of the clicked scene, or empty [PackedStringArray] if the menu was opened on empty space. The option callback will receive the path of the clicked scene, or empty [String] if none was clicked.
	**/
	CONTEXT_SLOT_SCENE_TABS();
	/**
		Context menu of 2D editor's basic right-click menu. [method _popup_menu] will be called with paths to all [CanvasItem] nodes under the cursor. You can fetch them using this code:
		[codeblock]
		func _popup_menu(paths):
			var canvas_item = Engine.get_main_loop().root.get_node(paths[0]); # Replace 0 with the desired index.
		[/codeblock]
		The paths array is empty if there weren't any nodes under cursor. The option callback will receive a typed array of [CanvasItem] nodes.
	**/
	CONTEXT_SLOT_2D_EDITOR();
	/**
		Context menu of the inspectors right-click menu. [method _popup_menu] will be called with an array of two items: The first will be the object's ID, the second will be the property name. An object can be retrieved from it's ID via [method @GlobalScope.instance_from_id] after converting it to an int. The option callback will receive the EditorProperty directly.
	**/
	CONTEXT_SLOT_INSPECTOR_PROPERTY();
}