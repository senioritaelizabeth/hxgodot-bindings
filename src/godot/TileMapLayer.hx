/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Node for 2D tile-based maps. A [TileMapLayer] uses a [TileSet] which contain a list of tiles which are used to create grid-based maps. Unlike the [TileMap] node, which is deprecated, [TileMapLayer] has only one layer of tiles. You can use several [TileMapLayer] to achieve the same result as a [TileMap] node.
	For performance reasons, all TileMap updates are batched at the end of a frame. Notably, this means that scene tiles from a [TileSetScenesCollectionSource] are initialized after their parent. This is only queued when inside the scene tree.
	To force an update earlier on, call [method update_internals].
	[b]Note:[/b] For performance and compatibility reasons, the coordinates serialized by [TileMapLayer] are limited to 16-bit signed integers, i.e. the range for X and Y coordinates is from [code]-32768[/code] to [code]32767[/code]. When saving tile data, tiles outside this range are wrapped.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class TileMapLayer extends godot.Node2D {
	public function new();
#if use_properties
	/**
		The raw tile map data as a byte array.
	**/
	@:index(null)
	@:getter("get_tile_map_data_as_array")
	@:setter("set_tile_map_data_from_array")
	@:reassignOnSubfieldEdit(set_tile_map_data_impl)
	public var tile_map_data(get, set) : godot.PackedByteArray;
#else

	/**
		The raw tile map data as a byte array.
	**/
	@:index(null)
	@:getter("get_tile_map_data_as_array")
	@:setter("set_tile_map_data_from_array")
	public var tile_map_data : godot.PackedByteArray;
#end
#if use_properties
	/**
		If [code]false[/code], disables this [TileMapLayer] completely (rendering, collision, navigation, scene tiles, etc.)
	**/
	@:index(null)
	@:getter("is_enabled")
	@:setter("set_enabled")
	public var enabled(get, set) : Bool;
#else

	/**
		If [code]false[/code], disables this [TileMapLayer] completely (rendering, collision, navigation, scene tiles, etc.)
	**/
	@:index(null)
	@:getter("is_enabled")
	@:setter("set_enabled")
	public var enabled : Bool;
#end
#if use_properties
	/**
		The [TileSet] used by this layer. The textures, collisions, and additional behavior of all available tiles are stored here.
	**/
	@:index(null)
	@:getter("get_tile_set")
	@:setter("set_tile_set")
	public var tile_set(get, set) : godot.TileSet;
#else

	/**
		The [TileSet] used by this layer. The textures, collisions, and additional behavior of all available tiles are stored here.
	**/
	@:index(null)
	@:getter("get_tile_set")
	@:setter("set_tile_set")
	public var tile_set : godot.TileSet;
#end
#if use_properties
	/**
		Enable or disable light occlusion.
	**/
	@:index(null)
	@:getter("is_occlusion_enabled")
	@:setter("set_occlusion_enabled")
	public var occlusion_enabled(get, set) : Bool;
#else

	/**
		Enable or disable light occlusion.
	**/
	@:index(null)
	@:getter("is_occlusion_enabled")
	@:setter("set_occlusion_enabled")
	public var occlusion_enabled : Bool;
#end
#if use_properties
	/**
		This Y-sort origin value is added to each tile's Y-sort origin value. This allows, for example, to fake a different height level. This can be useful for top-down view games.
	**/
	@:index(null)
	@:getter("get_y_sort_origin")
	@:setter("set_y_sort_origin")
	public var y_sort_origin(get, set) : Int;
#else

	/**
		This Y-sort origin value is added to each tile's Y-sort origin value. This allows, for example, to fake a different height level. This can be useful for top-down view games.
	**/
	@:index(null)
	@:getter("get_y_sort_origin")
	@:setter("set_y_sort_origin")
	public var y_sort_origin : Int;
#end
#if use_properties
	/**
		If [member CanvasItem.y_sort_enabled] is enabled, setting this to [code]true[/code] will reverse the order the tiles are drawn on the X-axis.
	**/
	@:index(null)
	@:getter("is_x_draw_order_reversed")
	@:setter("set_x_draw_order_reversed")
	public var x_draw_order_reversed(get, set) : Bool;
#else

	/**
		If [member CanvasItem.y_sort_enabled] is enabled, setting this to [code]true[/code] will reverse the order the tiles are drawn on the X-axis.
	**/
	@:index(null)
	@:getter("is_x_draw_order_reversed")
	@:setter("set_x_draw_order_reversed")
	public var x_draw_order_reversed : Bool;
#end
#if use_properties
	/**
		The [TileMapLayer]'s rendering quadrant size. A quadrant is a group of tiles to be drawn together on a single canvas item, for optimization purposes. [member rendering_quadrant_size] defines the length of a square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups together [code]16 * 16 = 256[/code] tiles.
		The quadrant size does not apply on a Y-sorted [TileMapLayer], as tiles are grouped by Y position instead in that case.
		[b]Note:[/b] As quadrants are created according to the map's coordinate system, the quadrant's "square shape" might not look like square in the [TileMapLayer]'s local coordinate system.
	**/
	@:index(null)
	@:getter("get_rendering_quadrant_size")
	@:setter("set_rendering_quadrant_size")
	public var rendering_quadrant_size(get, set) : Int;
#else

	/**
		The [TileMapLayer]'s rendering quadrant size. A quadrant is a group of tiles to be drawn together on a single canvas item, for optimization purposes. [member rendering_quadrant_size] defines the length of a square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups together [code]16 * 16 = 256[/code] tiles.
		The quadrant size does not apply on a Y-sorted [TileMapLayer], as tiles are grouped by Y position instead in that case.
		[b]Note:[/b] As quadrants are created according to the map's coordinate system, the quadrant's "square shape" might not look like square in the [TileMapLayer]'s local coordinate system.
	**/
	@:index(null)
	@:getter("get_rendering_quadrant_size")
	@:setter("set_rendering_quadrant_size")
	public var rendering_quadrant_size : Int;
#end
#if use_properties
	/**
		Enable or disable collisions.
	**/
	@:index(null)
	@:getter("is_collision_enabled")
	@:setter("set_collision_enabled")
	public var collision_enabled(get, set) : Bool;
#else

	/**
		Enable or disable collisions.
	**/
	@:index(null)
	@:getter("is_collision_enabled")
	@:setter("set_collision_enabled")
	public var collision_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], this [TileMapLayer] collision shapes will be instantiated as kinematic bodies. This can be needed for moving [TileMapLayer] nodes (i.e. moving platforms).
	**/
	@:index(null)
	@:getter("is_using_kinematic_bodies")
	@:setter("set_use_kinematic_bodies")
	public var use_kinematic_bodies(get, set) : Bool;
#else

	/**
		If [code]true[/code], this [TileMapLayer] collision shapes will be instantiated as kinematic bodies. This can be needed for moving [TileMapLayer] nodes (i.e. moving platforms).
	**/
	@:index(null)
	@:getter("is_using_kinematic_bodies")
	@:setter("set_use_kinematic_bodies")
	public var use_kinematic_bodies : Bool;
#end
#if !use_properties
	/**
		Show or hide the [TileMapLayer]'s collision shapes. If set to [constant DEBUG_VISIBILITY_MODE_DEFAULT], this depends on the show collision debug settings.
	**/
	@:index(null)
	@:getter("get_collision_visibility_mode")
	@:setter("set_collision_visibility_mode")
	public var collision_visibility_mode : Int;
#end
#if use_properties
	/**
		The [TileMapLayer]'s physics quadrant size. Within a physics quadrant, cells with similar physics properties are grouped together and their collision shapes get merged. [member physics_quadrant_size] defines the length of a square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups together [code]16 * 16 = 256[/code] tiles.
		[b]Note:[/b] As quadrants are created according to the map's coordinate system, the quadrant's "square shape" might not look like square in the [TileMapLayer]'s local coordinate system.
		[b]Note:[/b] This impacts the value returned by [method get_coords_for_body_rid]. Higher values will make that function less precise. To get the exact cell coordinates, you need to set [member physics_quadrant_size] to [code]1[/code], which disables physics chunking.
	**/
	@:index(null)
	@:getter("get_physics_quadrant_size")
	@:setter("set_physics_quadrant_size")
	public var physics_quadrant_size(get, set) : Int;
#else

	/**
		The [TileMapLayer]'s physics quadrant size. Within a physics quadrant, cells with similar physics properties are grouped together and their collision shapes get merged. [member physics_quadrant_size] defines the length of a square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups together [code]16 * 16 = 256[/code] tiles.
		[b]Note:[/b] As quadrants are created according to the map's coordinate system, the quadrant's "square shape" might not look like square in the [TileMapLayer]'s local coordinate system.
		[b]Note:[/b] This impacts the value returned by [method get_coords_for_body_rid]. Higher values will make that function less precise. To get the exact cell coordinates, you need to set [member physics_quadrant_size] to [code]1[/code], which disables physics chunking.
	**/
	@:index(null)
	@:getter("get_physics_quadrant_size")
	@:setter("set_physics_quadrant_size")
	public var physics_quadrant_size : Int;
#end
#if use_properties
	/**
		If [code]true[/code], navigation regions are enabled.
	**/
	@:index(null)
	@:getter("is_navigation_enabled")
	@:setter("set_navigation_enabled")
	public var navigation_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], navigation regions are enabled.
	**/
	@:index(null)
	@:getter("is_navigation_enabled")
	@:setter("set_navigation_enabled")
	public var navigation_enabled : Bool;
#end
#if !use_properties
	/**
		Show or hide the [TileMapLayer]'s navigation meshes. If set to [constant DEBUG_VISIBILITY_MODE_DEFAULT], this depends on the show navigation debug settings.
	**/
	@:index(null)
	@:getter("get_navigation_visibility_mode")
	@:setter("set_navigation_visibility_mode")
	public var navigation_visibility_mode : Int;
#end
	/**
		Should return [code]true[/code] if the tile at coordinates [param coords] requires a runtime update.
		[b]Warning:[/b] Make sure this function only returns [code]true[/code] when needed. Any tile processed at runtime without a need for it will imply a significant performance penalty.
		[b]Note:[/b] If the result of this function should change, use [method notify_runtime_tile_data_update] to notify the [TileMapLayer] it needs an update.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3715736492.)
	@:hash_compatibility(null)
	@:nativeName("_use_tile_data_runtime_update")
	public function _use_tile_data_runtime_update(coords:godot.Vector2i):Bool;
	/**
		Called with a [TileData] object about to be used internally by the [TileMapLayer], allowing its modification at runtime.
		This method is only called if [method _use_tile_data_runtime_update] is implemented and returns [code]true[/code] for the given tile [param coords].
		[b]Warning:[/b] The [param tile_data] object's sub-resources are the same as the one in the TileSet. Modifying them might impact the whole TileSet. Instead, make sure to duplicate those resources.
		[b]Note:[/b] If the properties of [param tile_data] object should change over time, use [method notify_runtime_tile_data_update] to notify the [TileMapLayer] it needs an update.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1627322126)
	@:hash_compatibility(null)
	@:nativeName("_tile_data_runtime_update")
	public function _tile_data_runtime_update(coords:godot.Vector2i, tile_data:godot.TileData):Void;
	/**
		Called when this [TileMapLayer]'s cells need an internal update. This update may be caused from individual cells being modified or by a change in the [member tile_set] (causing all cells to be queued for an update). The first call to this function is always for initializing all the [TileMapLayer]'s cells. [param coords] contains the coordinates of all modified cells, roughly in the order they were modified. [param forced_cleanup] is [code]true[/code] when the [TileMapLayer]'s internals should be fully cleaned up. This is the case when:
		- The layer is disabled;
		- The layer is not visible;
		- [member tile_set] is set to [code]null[/code];
		- The node is removed from the tree;
		- The node is freed.
		Note that any internal update happening while one of these conditions is verified is considered to be a "cleanup". See also [method update_internals].
		[b]Warning:[/b] Implementing this method may degrade the [TileMapLayer]'s performance.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3156113851.)
	@:hash_compatibility(null)
	@:nativeName("_update_cells")
	public function _update_cells(coords:Array<godot.Vector2i>, forced_cleanup:Bool):Void;
	/**
		Sets the tile identifiers for the cell at coordinates [param coords]. Each tile of the [TileSet] is identified using three parts:
		- The source identifier [param source_id] identifies a [TileSetSource] identifier. See [method TileSet.set_source_id],
		- The atlas coordinate identifier [param atlas_coords] identifies a tile coordinates in the atlas (if the source is a [TileSetAtlasSource]). For [TileSetScenesCollectionSource] it should always be [code]Vector2i(0, 0)[/code],
		- The alternative tile identifier [param alternative_tile] identifies a tile alternative in the atlas (if the source is a [TileSetAtlasSource]), and the scene for a [TileSetScenesCollectionSource].
		If [param source_id] is set to [code]-1[/code], [param atlas_coords] to [code]Vector2i(-1, -1)[/code], or [param alternative_tile] to [code]-1[/code], the cell will be erased. An erased cell gets [b]all[/b] its identifiers automatically set to their respective invalid values, namely [code]-1[/code], [code]Vector2i(-1, -1)[/code] and [code]-1[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2428518503.)
	@:hash_compatibility(null)
	@:nativeName("set_cell")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	@:argMeta(2, ":default_value"("Vector2i(-1, -1)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Vector2i(-1, -1)")) #end
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	public function set_cell(coords:godot.Vector2i, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end source_id:Int = -1, @:default_value("Vector2i(-1, -1)") #if gdscript @:noNullPad("Vector2i(-1, -1)") #end ?atlas_coords:godot.Vector2i, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end alternative_tile:Int = 0):Void;
	/**
		Erases the cell at coordinates [param coords].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("erase_cell")
	public function erase_cell(coords:godot.Vector2i):Void;
	/**
		Clears cells containing tiles that do not exist in the [member tile_set].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("fix_invalid_tiles")
	public function fix_invalid_tiles():Void;
	/**
		Clears all cells.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear")
	public function clear():Void;
	/**
		Returns the tile source ID of the cell at coordinates [param coords]. Returns [code]-1[/code] if the cell does not exist.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2485466453.)
	@:hash_compatibility(null)
	@:nativeName("get_cell_source_id")
	public function get_cell_source_id(coords:godot.Vector2i):Int;
	/**
		Returns the tile atlas coordinates ID of the cell at coordinates [param coords]. Returns [code]Vector2i(-1, -1)[/code] if the cell does not exist.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3050897911.)
	@:hash_compatibility(null)
	@:nativeName("get_cell_atlas_coords")
	public function get_cell_atlas_coords(coords:godot.Vector2i):godot.Vector2i;
	/**
		Returns the tile alternative ID of the cell at coordinates [param coords].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2485466453.)
	@:hash_compatibility(null)
	@:nativeName("get_cell_alternative_tile")
	public function get_cell_alternative_tile(coords:godot.Vector2i):Int;
	/**
		Returns the [TileData] object associated with the given cell, or [code]null[/code] if the cell does not exist or is not a [TileSetAtlasSource].
		[codeblock]
		func get_clicked_tile_power():
			var clicked_cell = tile_map_layer.local_to_map(tile_map_layer.get_local_mouse_position())
			var data = tile_map_layer.get_cell_tile_data(clicked_cell)
			if data:
				return data.get_custom_data("power")
			else:
				return 0
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(205084707)
	@:hash_compatibility(null)
	@:nativeName("get_cell_tile_data")
	public function get_cell_tile_data(coords:godot.Vector2i):godot.TileData;
	/**
		Returns [code]true[/code] if the cell at coordinates [param coords] is flipped horizontally. The result is valid only for atlas sources.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3900751641.)
	@:hash_compatibility(null)
	@:nativeName("is_cell_flipped_h")
	public function is_cell_flipped_h(coords:godot.Vector2i):Bool;
	/**
		Returns [code]true[/code] if the cell at coordinates [param coords] is flipped vertically. The result is valid only for atlas sources.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3900751641.)
	@:hash_compatibility(null)
	@:nativeName("is_cell_flipped_v")
	public function is_cell_flipped_v(coords:godot.Vector2i):Bool;
	/**
		Returns [code]true[/code] if the cell at coordinates [param coords] is transposed. The result is valid only for atlas sources.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3900751641.)
	@:hash_compatibility(null)
	@:nativeName("is_cell_transposed")
	public function is_cell_transposed(coords:godot.Vector2i):Bool;
	/**
		Returns a [Vector2i] array with the positions of all cells containing a tile. A cell is considered empty if its source identifier equals [code]-1[/code], its atlas coordinate identifier is [code]Vector2(-1, -1)[/code] and its alternative identifier is [code]-1[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_used_cells")
	public function get_used_cells():Array<godot.Vector2i>;
	/**
		Returns a [Vector2i] array with the positions of all cells containing a tile. Tiles may be filtered according to their source ([param source_id]), their atlas coordinates ([param atlas_coords]), or alternative id ([param alternative_tile]).
		If a parameter has its value set to the default one, this parameter is not used to filter a cell. Thus, if all parameters have their respective default values, this method returns the same result as [method get_used_cells].
		A cell is considered empty if its source identifier equals [code]-1[/code], its atlas coordinate identifier is [code]Vector2(-1, -1)[/code] and its alternative identifier is [code]-1[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4175304538.)
	@:hash_compatibility(null)
	@:nativeName("get_used_cells_by_id")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	@:argMeta(1, ":default_value"("Vector2i(-1, -1)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector2i(-1, -1)")) #end
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	public function get_used_cells_by_id(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end source_id:Int = -1, @:default_value("Vector2i(-1, -1)") #if gdscript @:noNullPad("Vector2i(-1, -1)") #end ?atlas_coords:godot.Vector2i, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end alternative_tile:Int = -1):Array<godot.Vector2i>;
	/**
		Returns a rectangle enclosing the used (non-empty) tiles of the map.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(410525958)
	@:hash_compatibility(null)
	@:nativeName("get_used_rect")
	public function get_used_rect():godot.Rect2i;
	/**
		Creates and returns a new [TileMapPattern] from the given array of cells. See also [method set_pattern].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3820813253.)
	@:hash_compatibility(null)
	@:nativeName("get_pattern")
	public function get_pattern(coords_array:Array<godot.Vector2i>):godot.TileMapPattern;
	/**
		Pastes the [TileMapPattern] at the given [param position] in the tile map. See also [method get_pattern].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1491151770)
	@:hash_compatibility(null)
	@:nativeName("set_pattern")
	public function set_pattern(position:godot.Vector2i, pattern:godot.TileMapPattern):Void;
	/**
		Update all the cells in the [param cells] coordinates array so that they use the given [param terrain] for the given [param terrain_set]. If an updated cell has the same terrain as one of its neighboring cells, this function tries to join the two. This function might update neighboring tiles if needed to create correct terrain transitions.
		If [param ignore_empty_terrains] is [code]true[/code], empty terrains will be ignored when trying to find the best fitting tile for the given terrain constraints.
		[b]Note:[/b] To work correctly, this method requires the [TileMapLayer]'s TileSet to have terrains set up with all required terrain combinations. Otherwise, it may produce unexpected results.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(748968311)
	@:hash_compatibility(null)
	@:nativeName("set_cells_terrain_connect")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":default_value"("true"))
	#if gdscript @:argMeta(3, ":noNullPad"("true")) #end
	public function set_cells_terrain_connect(cells:Array<godot.Vector2i>, @:meta("int32") terrain_set:Int, @:meta("int32") terrain:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end ignore_empty_terrains:Bool = true):Void;
	/**
		Update all the cells in the [param path] coordinates array so that they use the given [param terrain] for the given [param terrain_set]. The function will also connect two successive cell in the path with the same terrain. This function might update neighboring tiles if needed to create correct terrain transitions.
		If [param ignore_empty_terrains] is [code]true[/code], empty terrains will be ignored when trying to find the best fitting tile for the given terrain constraints.
		[b]Note:[/b] To work correctly, this method requires the [TileMapLayer]'s TileSet to have terrains set up with all required terrain combinations. Otherwise, it may produce unexpected results.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(748968311)
	@:hash_compatibility(null)
	@:nativeName("set_cells_terrain_path")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":default_value"("true"))
	#if gdscript @:argMeta(3, ":noNullPad"("true")) #end
	public function set_cells_terrain_path(path:Array<godot.Vector2i>, @:meta("int32") terrain_set:Int, @:meta("int32") terrain:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end ignore_empty_terrains:Bool = true):Void;
	/**
		Returns whether the provided [param body] [RID] belongs to one of this [TileMapLayer]'s cells.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("has_body_rid")
	public function has_body_rid(body:godot.RID):Bool;
	/**
		Returns the coordinates of the physics quadrant (see [member physics_quadrant_size]) for given physics body [RID]. Such an [RID] can be retrieved from [method KinematicCollision2D.get_collider_rid], when colliding with a tile.
		[b]Note:[/b] Higher values of [member physics_quadrant_size] will make this function less precise. To get the exact cell coordinates, you need to set [member physics_quadrant_size] to [code]1[/code], which disables physics chunking.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(733700038)
	@:hash_compatibility(null)
	@:nativeName("get_coords_for_body_rid")
	public function get_coords_for_body_rid(body:godot.RID):godot.Vector2i;
	/**
		Triggers a direct update of the [TileMapLayer]. Usually, calling this function is not needed, as [TileMapLayer] node updates automatically when one of its properties or cells is modified.
		However, for performance reasons, those updates are batched and delayed to the end of the frame. Calling this function will force the [TileMapLayer] to update right away instead.
		[b]Warning:[/b] Updating the [TileMapLayer] is computationally expensive and may impact performance. Try to limit the number of updates and how many tiles they impact.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("update_internals")
	public function update_internals():Void;
	/**
		Notifies the [TileMapLayer] node that calls to [method _use_tile_data_runtime_update] or [method _tile_data_runtime_update] will lead to different results. This will thus trigger a [TileMapLayer] update.
		[b]Warning:[/b] Updating the [TileMapLayer] is computationally expensive and may impact performance. Try to limit the number of calls to this function to avoid unnecessary update.
		[b]Note:[/b] This does not trigger a direct update of the [TileMapLayer], the update will be done at the end of the frame as usual (unless you call [method update_internals]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility([2275361663.])
	@:nativeName("notify_runtime_tile_data_update")
	public function notify_runtime_tile_data_update():Void;
	/**
		Returns for the given coordinates [param coords_in_pattern] in a [TileMapPattern] the corresponding cell coordinates if the pattern was pasted at the [param position_in_tilemap] coordinates (see [method set_pattern]). This mapping is required as in half-offset tile shapes, the mapping might not work by calculating [code]position_in_tile_map + coords_in_pattern[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1864516957)
	@:hash_compatibility(null)
	@:nativeName("map_pattern")
	public function map_pattern(position_in_tilemap:godot.Vector2i, coords_in_pattern:godot.Vector2i, pattern:godot.TileMapPattern):godot.Vector2i;
	/**
		Returns the list of all neighboring cells to the one at [param coords]. Any neighboring cell is one that is touching edges, so for a square cell 4 cells would be returned, for a hexagon 6 cells are returned.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2673526557.)
	@:hash_compatibility(null)
	@:nativeName("get_surrounding_cells")
	public function get_surrounding_cells(coords:godot.Vector2i):Array<godot.Vector2i>;
	/**
		Returns the neighboring cell to the one at coordinates [param coords], identified by the [param neighbor] direction. This method takes into account the different layouts a TileMap can take.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(986575103)
	@:hash_compatibility(null)
	@:nativeName("get_neighbor_cell")
	public function get_neighbor_cell(coords:godot.Vector2i, neighbor:godot.TileSet_CellNeighbor):godot.Vector2i;
	/**
		Returns the centered position of a cell in the [TileMapLayer]'s local coordinate space. To convert the returned value into global coordinates, use [method Node2D.to_global]. See also [method local_to_map].
		[b]Note:[/b] This may not correspond to the visual position of the tile, i.e. it ignores the [member TileData.texture_origin] property of individual tiles.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(108438297)
	@:hash_compatibility(null)
	@:nativeName("map_to_local")
	public function map_to_local(map_position:godot.Vector2i):godot.Vector2;
	/**
		Returns the map coordinates of the cell containing the given [param local_position]. If [param local_position] is in global coordinates, consider using [method Node2D.to_local] before passing it to this method. See also [method map_to_local].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(837806996)
	@:hash_compatibility(null)
	@:nativeName("local_to_map")
	public function local_to_map(local_position:godot.Vector2):godot.Vector2i;
#if use_properties
	public extern inline function set_tile_map_data(v: godot.PackedByteArray): godot.PackedByteArray {
		set_tile_map_data_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2971499966.)
	@:hash_compatibility(null)
	@:nativeName("set_tile_map_data_from_array")
	@:native("set_tile_map_data")
	public function set_tile_map_data_impl(tile_map_layer_data:godot.PackedByteArray):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2971499966.)
	@:hash_compatibility(null)
	@:nativeName("set_tile_map_data_from_array")
	@:native("set_tile_map_data_from_array")
	public function set_tile_map_data(tile_map_layer_data:godot.PackedByteArray):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2362200018.)
	@:hash_compatibility(null)
	@:nativeName("get_tile_map_data_as_array")
	@:native("get_tile_map_data_as_array")
	public function get_tile_map_data():godot.PackedByteArray;
#if use_properties
	public extern inline function set_enabled(v: Bool): Bool {
		set_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_enabled")
	@:native("set_enabled")
	public function set_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_enabled")
	public function set_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_enabled")
	@:native("is_enabled")
	public function get_enabled():Bool;
#if use_properties
	public extern inline function set_tile_set(v: godot.TileSet): godot.TileSet {
		set_tile_set_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(774531446)
	@:hash_compatibility(null)
	@:nativeName("set_tile_set")
	@:native("set_tile_set")
	public function set_tile_set_impl(tile_set:godot.TileSet):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(774531446)
	@:hash_compatibility(null)
	@:nativeName("set_tile_set")
	public function set_tile_set(tile_set:godot.TileSet):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2678226422.)
	@:hash_compatibility(null)
	@:nativeName("get_tile_set")
	public function get_tile_set():godot.TileSet;
#if use_properties
	public extern inline function set_y_sort_origin(v: Int): Int {
		set_y_sort_origin_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_y_sort_origin")
	@:native("set_y_sort_origin")
	@:argMeta(0, ":meta"("int32"))
	public function set_y_sort_origin_impl(@:meta("int32") y_sort_origin:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_y_sort_origin")
	@:argMeta(0, ":meta"("int32"))
	public function set_y_sort_origin(@:meta("int32") y_sort_origin:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_y_sort_origin")
	public function get_y_sort_origin():Int;
#if use_properties
	public extern inline function set_x_draw_order_reversed(v: Bool): Bool {
		set_x_draw_order_reversed_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_x_draw_order_reversed")
	@:native("set_x_draw_order_reversed")
	public function set_x_draw_order_reversed_impl(x_draw_order_reversed:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_x_draw_order_reversed")
	public function set_x_draw_order_reversed(x_draw_order_reversed:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_x_draw_order_reversed")
	@:native("is_x_draw_order_reversed")
	public function get_x_draw_order_reversed():Bool;
#if use_properties
	public extern inline function set_rendering_quadrant_size(v: Int): Int {
		set_rendering_quadrant_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_rendering_quadrant_size")
	@:native("set_rendering_quadrant_size")
	@:argMeta(0, ":meta"("int32"))
	public function set_rendering_quadrant_size_impl(@:meta("int32") size:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_rendering_quadrant_size")
	@:argMeta(0, ":meta"("int32"))
	public function set_rendering_quadrant_size(@:meta("int32") size:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_rendering_quadrant_size")
	public function get_rendering_quadrant_size():Int;
#if use_properties
	public extern inline function set_collision_enabled(v: Bool): Bool {
		set_collision_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_collision_enabled")
	@:native("set_collision_enabled")
	public function set_collision_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_collision_enabled")
	public function set_collision_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_collision_enabled")
	@:native("is_collision_enabled")
	public function get_collision_enabled():Bool;
#if use_properties
	public extern inline function set_use_kinematic_bodies(v: Bool): Bool {
		set_use_kinematic_bodies_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_kinematic_bodies")
	@:native("set_use_kinematic_bodies")
	public function set_use_kinematic_bodies_impl(use_kinematic_bodies:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_kinematic_bodies")
	public function set_use_kinematic_bodies(use_kinematic_bodies:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_using_kinematic_bodies")
	@:native("is_using_kinematic_bodies")
	public function get_use_kinematic_bodies():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3508099847.)
	@:hash_compatibility(null)
	@:nativeName("set_collision_visibility_mode")
	public function set_collision_visibility_mode(visibility_mode:godot.TileMapLayer_DebugVisibilityMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(338220793)
	@:hash_compatibility(null)
	@:nativeName("get_collision_visibility_mode")
	public function get_collision_visibility_mode():godot.TileMapLayer_DebugVisibilityMode;
#if use_properties
	public extern inline function set_physics_quadrant_size(v: Int): Int {
		set_physics_quadrant_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_physics_quadrant_size")
	@:native("set_physics_quadrant_size")
	@:argMeta(0, ":meta"("int32"))
	public function set_physics_quadrant_size_impl(@:meta("int32") size:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_physics_quadrant_size")
	@:argMeta(0, ":meta"("int32"))
	public function set_physics_quadrant_size(@:meta("int32") size:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_physics_quadrant_size")
	public function get_physics_quadrant_size():Int;
#if use_properties
	public extern inline function set_occlusion_enabled(v: Bool): Bool {
		set_occlusion_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_occlusion_enabled")
	@:native("set_occlusion_enabled")
	public function set_occlusion_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_occlusion_enabled")
	public function set_occlusion_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_occlusion_enabled")
	@:native("is_occlusion_enabled")
	public function get_occlusion_enabled():Bool;
#if use_properties
	public extern inline function set_navigation_enabled(v: Bool): Bool {
		set_navigation_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_navigation_enabled")
	@:native("set_navigation_enabled")
	public function set_navigation_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_navigation_enabled")
	public function set_navigation_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_navigation_enabled")
	@:native("is_navigation_enabled")
	public function get_navigation_enabled():Bool;
	/**
		Sets a custom [param map] as a [NavigationServer2D] navigation map. If not set, uses the default [World2D] navigation map instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("set_navigation_map")
	public function set_navigation_map(map:godot.RID):Void;
	/**
		Returns the [RID] of the [NavigationServer2D] navigation used by this [TileMapLayer].
		By default this returns the default [World2D] navigation map, unless a custom map was provided using [method set_navigation_map].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_navigation_map")
	public function get_navigation_map():godot.RID;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3508099847.)
	@:hash_compatibility(null)
	@:nativeName("set_navigation_visibility_mode")
	public function set_navigation_visibility_mode(show_navigation:godot.TileMapLayer_DebugVisibilityMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(338220793)
	@:hash_compatibility(null)
	@:nativeName("get_navigation_visibility_mode")
	public function get_navigation_visibility_mode():godot.TileMapLayer_DebugVisibilityMode;
	/**
		Emitted when this [TileMapLayer]'s properties changes. This includes modified cells, properties, or changes made to its assigned [TileSet].
		[b]Note:[/b] This signal may be emitted very often when batch-modifying a [TileMapLayer]. Avoid executing complex processing in a connected function, and consider delaying it to the end of the frame instead (i.e. calling [method Object.call_deferred]).
	**/
	@:signal
	@:nativeName("changed")
	public var changed : godot.Signal;
}