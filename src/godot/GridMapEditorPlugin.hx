/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	GridMapEditorPlugin provides access to the [GridMap] editor functionality.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class GridMapEditorPlugin extends godot.EditorPlugin {
	public function new();
	/**
		Returns the [GridMap] node currently edited by the grid map editor.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1184264483)
	@:hash_compatibility(null)
	@:nativeName("get_current_grid_map")
	public function get_current_grid_map():godot.GridMap;
	/**
		Selects the cells inside the given bounds from [param begin] to [param end].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3659408297.)
	@:hash_compatibility(null)
	@:nativeName("set_selection")
	public function set_selection(begin:godot.Vector3i, end:godot.Vector3i):Void;
	/**
		Deselects any currently selected cells.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_selection")
	public function clear_selection():Void;
	/**
		Returns the cell coordinate bounds of the current selection. Use [method has_selection] to check if there is an active selection.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1068685055)
	@:hash_compatibility(null)
	@:nativeName("get_selection")
	public function get_selection():godot.AABB;
	/**
		Returns [code]true[/code] if there are selected cells.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_selection")
	public function has_selection():Bool;
	/**
		Returns an array of [Vector3i]s with the selected cells' coordinates.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_selected_cells")
	public function get_selected_cells():GodotArray;
	/**
		Selects the [MeshLibrary] item with the given index in the grid map editor's palette. If a negative index is given, no item will be selected. If a value greater than the last index is given, the last item will be selected.
		[b]Note:[/b] The indices might not be in the same order as they appear in the editor's interface.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(998575451)
	@:hash_compatibility(null)
	@:nativeName("set_selected_palette_item")
	@:argMeta(0, ":meta"("int32"))
	public function set_selected_palette_item(@:meta("int32") item:Int):Void;
	/**
		Returns the index of the selected [MeshLibrary] item in the grid map editor's palette or [code]-1[/code] if no item is selected.
		[b]Note:[/b] The indices might not be in the same order as they appear in the editor's interface.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_selected_palette_item")
	public function get_selected_palette_item():Int;
}