/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	NavigationServer3D is the server that handles navigation maps, regions and agents. It does not handle A* navigation from [AStar3D].
	Maps are divided into regions, which are composed of navigation meshes. Together, they define the navigable areas in the 3D world.
	[b]Note:[/b] Most [NavigationServer3D] changes take effect after the next physics frame and not immediately. This includes all changes made to maps, regions or agents by navigation-related nodes in the scene tree or made through scripts.
	For two regions to be connected to each other, they must share a similar edge. An edge is considered connected to another if both of its two vertices are at a distance less than [code]edge_connection_margin[/code] to the respective other edge's vertex.
	You may assign navigation layers to regions with [method NavigationServer3D.region_set_navigation_layers], which then can be checked upon when requesting a path with [method NavigationServer3D.map_get_path]. This can be used to allow or deny certain areas for some objects.
	To use the collision avoidance system, you may use agents. You can set an agent's target velocity, then the servers will emit a callback with a modified velocity.
	[b]Note:[/b] The collision avoidance system ignores regions. Using the modified velocity directly may move an agent outside of the traversable area. This is a limitation of the collision avoidance system, any more complex situation may require the use of the physics engine.
	This server keeps tracks of any call and executes them during the sync phase. This means that you can request any change to the map, using any thread, without worrying.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class NavigationServer3D extends godot.Object {
	/**
		Returns all created navigation map [RID]s on the NavigationServer. This returns both 2D and 3D created navigation maps as there is technically no distinction between them.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_maps")
	public static function get_maps():Array<godot.RID>;
	/**
		Create a new map.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("map_create")
	public static function map_create():godot.RID;
	/**
		Sets the map active.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("map_set_active")
	public static function map_set_active(map:godot.RID, active:Bool):Void;
	/**
		Returns [code]true[/code] if the map is active.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("map_is_active")
	public static function map_is_active(map:godot.RID):Bool;
	/**
		Sets the map up direction.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("map_set_up")
	public static function map_set_up(map:godot.RID, up:godot.Vector3):Void;
	/**
		Returns the map's up direction.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("map_get_up")
	public static function map_get_up(map:godot.RID):godot.Vector3;
	/**
		Sets the map cell size used to rasterize the navigation mesh vertices on the XZ plane. Must match with the cell size of the used navigation meshes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("map_set_cell_size")
	@:argMeta(1, ":meta"("float"))
	public static function map_set_cell_size(map:godot.RID, @:meta("float") cell_size:Float):Void;
	/**
		Returns the map cell size used to rasterize the navigation mesh vertices on the XZ plane.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("map_get_cell_size")
	public static function map_get_cell_size(map:godot.RID):Float;
	/**
		Sets the map cell height used to rasterize the navigation mesh vertices on the Y axis. Must match with the cell height of the used navigation meshes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("map_set_cell_height")
	@:argMeta(1, ":meta"("float"))
	public static function map_set_cell_height(map:godot.RID, @:meta("float") cell_height:Float):Void;
	/**
		Returns the map cell height used to rasterize the navigation mesh vertices on the Y axis.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("map_get_cell_height")
	public static function map_get_cell_height(map:godot.RID):Float;
	/**
		Set the map's internal merge rasterizer cell scale used to control merging sensitivity.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("map_set_merge_rasterizer_cell_scale")
	@:argMeta(1, ":meta"("float"))
	public static function map_set_merge_rasterizer_cell_scale(map:godot.RID, @:meta("float") scale:Float):Void;
	/**
		Returns map's internal merge rasterizer cell scale.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("map_get_merge_rasterizer_cell_scale")
	public static function map_get_merge_rasterizer_cell_scale(map:godot.RID):Float;
	/**
		Set the navigation [param map] edge connection use. If [param enabled] is [code]true[/code], the navigation map allows navigation regions to use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("map_set_use_edge_connections")
	public static function map_set_use_edge_connections(map:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the navigation [param map] allows navigation regions to use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("map_get_use_edge_connections")
	public static function map_get_use_edge_connections(map:godot.RID):Bool;
	/**
		Set the map edge connection margin used to weld the compatible region edges.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("map_set_edge_connection_margin")
	@:argMeta(1, ":meta"("float"))
	public static function map_set_edge_connection_margin(map:godot.RID, @:meta("float") margin:Float):Void;
	/**
		Returns the edge connection margin of the map. This distance is the minimum vertex distance needed to connect two edges from different regions.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("map_get_edge_connection_margin")
	public static function map_get_edge_connection_margin(map:godot.RID):Float;
	/**
		Set the map's link connection radius used to connect links to navigation polygons.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("map_set_link_connection_radius")
	@:argMeta(1, ":meta"("float"))
	public static function map_set_link_connection_radius(map:godot.RID, @:meta("float") radius:Float):Void;
	/**
		Returns the link connection radius of the map. This distance is the maximum range any link will search for navigation mesh polygons to connect to.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("map_get_link_connection_radius")
	public static function map_get_link_connection_radius(map:godot.RID):Float;
	/**
		Returns the navigation path to reach the destination from the origin. [param navigation_layers] is a bitmask of all region navigation layers that are allowed to be in the path.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(276783190)
	@:hash_compatibility([1187418690, 2121045993])
	@:nativeName("map_get_path")
	@:argMeta(4, ":meta"("uint32"))
	@:argMeta(4, ":default_value"("1"))
	#if gdscript @:argMeta(4, ":noNullPad"("1")) #end
	public static function map_get_path(map:godot.RID, origin:godot.Vector3, destination:godot.Vector3, optimize:Bool, @:meta("uint32") @:default_value("1") #if gdscript @:noNullPad("1") #end navigation_layers:Int = 1):godot.PackedVector3Array;
	/**
		Returns the navigation mesh surface point closest to the provided [param start] and [param end] segment on the navigation [param map].
		If [param use_collision] is [code]true[/code], a closest point test is only done when the segment intersects with the navigation mesh surface.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3830095642.)
	@:hash_compatibility(null)
	@:nativeName("map_get_closest_point_to_segment")
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public static function map_get_closest_point_to_segment(map:godot.RID, start:godot.Vector3, end:godot.Vector3, @:default_value("false") #if gdscript @:noNullPad("false") #end use_collision:Bool = false):godot.Vector3;
	/**
		Returns the navigation mesh surface point closest to the provided [param to_point] on the navigation [param map].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2056183332)
	@:hash_compatibility(null)
	@:nativeName("map_get_closest_point")
	public static function map_get_closest_point(map:godot.RID, to_point:godot.Vector3):godot.Vector3;
	/**
		Returns the navigation mesh surface normal closest to the provided [param to_point] on the navigation [param map].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2056183332)
	@:hash_compatibility(null)
	@:nativeName("map_get_closest_point_normal")
	public static function map_get_closest_point_normal(map:godot.RID, to_point:godot.Vector3):godot.Vector3;
	/**
		Returns the owner region RID for the navigation mesh surface point closest to the provided [param to_point] on the navigation [param map].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(553364610)
	@:hash_compatibility(null)
	@:nativeName("map_get_closest_point_owner")
	public static function map_get_closest_point_owner(map:godot.RID, to_point:godot.Vector3):godot.RID;
	/**
		Returns all navigation link [RID]s that are currently assigned to the requested navigation [param map].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2684255073.)
	@:hash_compatibility(null)
	@:nativeName("map_get_links")
	public static function map_get_links(map:godot.RID):Array<godot.RID>;
	/**
		Returns all navigation regions [RID]s that are currently assigned to the requested navigation [param map].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2684255073.)
	@:hash_compatibility(null)
	@:nativeName("map_get_regions")
	public static function map_get_regions(map:godot.RID):Array<godot.RID>;
	/**
		Returns all navigation agents [RID]s that are currently assigned to the requested navigation [param map].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2684255073.)
	@:hash_compatibility(null)
	@:nativeName("map_get_agents")
	public static function map_get_agents(map:godot.RID):Array<godot.RID>;
	/**
		Returns all navigation obstacle [RID]s that are currently assigned to the requested navigation [param map].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2684255073.)
	@:hash_compatibility(null)
	@:nativeName("map_get_obstacles")
	public static function map_get_obstacles(map:godot.RID):Array<godot.RID>;
	/**
		This function immediately forces synchronization of the specified navigation [param map] [RID]. By default navigation maps are only synchronized at the end of each physics frame. This function can be used to immediately (re)calculate all the navigation meshes and region connections of the navigation map. This makes it possible to query a navigation path for a changed map immediately and in the same frame (multiple times if needed).
		Due to technical restrictions the current NavigationServer command queue will be flushed. This means all already queued update commands for this physics frame will be executed, even those intended for other maps, regions and agents not part of the specified map. The expensive computation of the navigation meshes and region connections of a map will only be done for the specified map. Other maps will receive the normal synchronization at the end of the physics frame. Should the specified map receive changes after the forced update it will update again as well when the other maps receive their update.
		Avoidance processing and dispatch of the [code]safe_velocity[/code] signals is unaffected by this function and continues to happen for all maps and agents at the end of the physics frame.
		[b]Note:[/b] With great power comes great responsibility. This function should only be used by users that really know what they are doing and have a good reason for it. Forcing an immediate update of a navigation map requires locking the NavigationServer and flushing the entire NavigationServer command queue. Not only can this severely impact the performance of a game but it can also introduce bugs if used inappropriately without much foresight.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("map_force_update")
	public static function map_force_update(map:godot.RID):Void;
	/**
		Returns the current iteration id of the navigation map. Every time the navigation map changes and synchronizes the iteration id increases. An iteration id of 0 means the navigation map has never synchronized.
		[b]Note:[/b] The iteration id will wrap back to 1 after reaching its range limit.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("map_get_iteration_id")
	public static function map_get_iteration_id(map:godot.RID):Int;
	/**
		If [param enabled] is [code]true[/code] the [param map] synchronization uses an async process that runs on a background thread.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("map_set_use_async_iterations")
	public static function map_set_use_async_iterations(map:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the [param map] synchronization uses an async process that runs on a background thread.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("map_get_use_async_iterations")
	public static function map_get_use_async_iterations(map:godot.RID):Bool;
	/**
		Returns a random position picked from all map region polygons with matching [param navigation_layers].
		If [param uniformly] is [code]true[/code], all map regions, polygons, and faces are weighted by their surface area (slower).
		If [param uniformly] is [code]false[/code], just a random region and a random polygon are picked (faster).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(722801526)
	@:hash_compatibility(null)
	@:nativeName("map_get_random_point")
	@:argMeta(1, ":meta"("uint32"))
	public static function map_get_random_point(map:godot.RID, @:meta("uint32") navigation_layers:Int, uniformly:Bool):godot.Vector3;
	/**
		Queries a path in a given navigation map. Start and target position and other parameters are defined through [NavigationPathQueryParameters3D]. Updates the provided [NavigationPathQueryResult3D] result object with the path among other results requested by the query. After the process is finished the optional [param callback] will be called.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2146930868)
	@:hash_compatibility([3415008901.])
	@:nativeName("query_path")
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	public static function query_path(parameters:godot.NavigationPathQueryParameters3D, result:godot.NavigationPathQueryResult3D, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable):Void;
	/**
		Creates a new region.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("region_create")
	public static function region_create():godot.RID;
	/**
		Returns the current iteration ID of the navigation region. Every time the navigation region changes and synchronizes, the iteration ID increases. An iteration ID of [code]0[/code] means the navigation region has never synchronized.
		[b]Note:[/b] The iteration ID will wrap around to [code]1[/code] after reaching its range limit.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("region_get_iteration_id")
	public static function region_get_iteration_id(region:godot.RID):Int;
	/**
		If [param enabled] is [code]true[/code] the [param region] uses an async synchronization process that runs on a background thread.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("region_set_use_async_iterations")
	public static function region_set_use_async_iterations(region:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the [param region] uses an async synchronization process that runs on a background thread.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("region_get_use_async_iterations")
	public static function region_get_use_async_iterations(region:godot.RID):Bool;
	/**
		If [param enabled] is [code]true[/code], the specified [param region] will contribute to its current navigation map.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("region_set_enabled")
	public static function region_set_enabled(region:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the specified [param region] is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("region_get_enabled")
	public static function region_get_enabled(region:godot.RID):Bool;
	/**
		If [param enabled] is [code]true[/code], the navigation [param region] will use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("region_set_use_edge_connections")
	public static function region_set_use_edge_connections(region:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the navigation [param region] is set to use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("region_get_use_edge_connections")
	public static function region_get_use_edge_connections(region:godot.RID):Bool;
	/**
		Sets the [param enter_cost] for this [param region].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("region_set_enter_cost")
	@:argMeta(1, ":meta"("float"))
	public static function region_set_enter_cost(region:godot.RID, @:meta("float") enter_cost:Float):Void;
	/**
		Returns the enter cost of this [param region].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("region_get_enter_cost")
	public static function region_get_enter_cost(region:godot.RID):Float;
	/**
		Sets the [param travel_cost] for this [param region].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("region_set_travel_cost")
	@:argMeta(1, ":meta"("float"))
	public static function region_set_travel_cost(region:godot.RID, @:meta("float") travel_cost:Float):Void;
	/**
		Returns the travel cost of this [param region].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("region_get_travel_cost")
	public static function region_get_travel_cost(region:godot.RID):Float;
	/**
		Set the [code]ObjectID[/code] of the object which manages this region.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("region_set_owner_id")
	@:argMeta(1, ":meta"("uint64"))
	public static function region_set_owner_id(region:godot.RID, @:meta("uint64") owner_id:Int):Void;
	/**
		Returns the [code]ObjectID[/code] of the object which manages this region.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("region_get_owner_id")
	public static function region_get_owner_id(region:godot.RID):Int;
	/**
		Returns [code]true[/code] if the provided [param point] in world space is currently owned by the provided navigation [param region]. Owned in this context means that one of the region's navigation mesh polygon faces has a possible position at the closest distance to this point compared to all other navigation meshes from other navigation regions that are also registered on the navigation map of the provided region.
		If multiple navigation meshes have positions at equal distance the navigation region whose polygons are processed first wins the ownership. Polygons are processed in the same order that navigation regions were registered on the NavigationServer.
		[b]Note:[/b] If navigation meshes from different navigation regions overlap (which should be avoided in general) the result might not be what is expected.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2360011153.)
	@:hash_compatibility(null)
	@:nativeName("region_owns_point")
	public static function region_owns_point(region:godot.RID, point:godot.Vector3):Bool;
	/**
		Sets the map for the region.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("region_set_map")
	public static function region_set_map(region:godot.RID, map:godot.RID):Void;
	/**
		Returns the navigation map [RID] the requested [param region] is currently assigned to.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("region_get_map")
	public static function region_get_map(region:godot.RID):godot.RID;
	/**
		Set the region's navigation layers. This allows selecting regions from a path request (when using [method NavigationServer3D.map_get_path]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("region_set_navigation_layers")
	@:argMeta(1, ":meta"("uint32"))
	public static function region_set_navigation_layers(region:godot.RID, @:meta("uint32") navigation_layers:Int):Void;
	/**
		Returns the region's navigation layers.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("region_get_navigation_layers")
	public static function region_get_navigation_layers(region:godot.RID):Int;
	/**
		Sets the global transformation for the region.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3935195649.)
	@:hash_compatibility(null)
	@:nativeName("region_set_transform")
	public static function region_set_transform(region:godot.RID, transform:godot.Transform3D):Void;
	/**
		Returns the global transformation of this [param region].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1128465797)
	@:hash_compatibility(null)
	@:nativeName("region_get_transform")
	public static function region_get_transform(region:godot.RID):godot.Transform3D;
	/**
		Sets the navigation mesh for the region.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2764952978.)
	@:hash_compatibility(null)
	@:nativeName("region_set_navigation_mesh")
	public static function region_set_navigation_mesh(region:godot.RID, navigation_mesh:godot.NavigationMesh):Void;
	/**
		Bakes the [param navigation_mesh] with bake source geometry collected starting from the [param root_node].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1401173477)
	@:hash_compatibility(null)
	@:nativeName("region_bake_navigation_mesh")
	public static function region_bake_navigation_mesh(navigation_mesh:godot.NavigationMesh, root_node:godot.Node):Void;
	/**
		Returns how many connections this [param region] has with other regions in the map.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("region_get_connections_count")
	public static function region_get_connections_count(region:godot.RID):Int;
	/**
		Returns the starting point of a connection door. [param connection] is an index between 0 and the return value of [method region_get_connections_count].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3440143363.)
	@:hash_compatibility(null)
	@:nativeName("region_get_connection_pathway_start")
	@:argMeta(1, ":meta"("int32"))
	public static function region_get_connection_pathway_start(region:godot.RID, @:meta("int32") connection:Int):godot.Vector3;
	/**
		Returns the ending point of a connection door. [param connection] is an index between 0 and the return value of [method region_get_connections_count].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3440143363.)
	@:hash_compatibility(null)
	@:nativeName("region_get_connection_pathway_end")
	@:argMeta(1, ":meta"("int32"))
	public static function region_get_connection_pathway_end(region:godot.RID, @:meta("int32") connection:Int):godot.Vector3;
	/**
		Returns the navigation mesh surface point closest to the provided [param start] and [param end] segment on the navigation [param region].
		If [param use_collision] is [code]true[/code], a closest point test is only done when the segment intersects with the navigation mesh surface.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3830095642.)
	@:hash_compatibility(null)
	@:nativeName("region_get_closest_point_to_segment")
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public static function region_get_closest_point_to_segment(region:godot.RID, start:godot.Vector3, end:godot.Vector3, @:default_value("false") #if gdscript @:noNullPad("false") #end use_collision:Bool = false):godot.Vector3;
	/**
		Returns the navigation mesh surface point closest to the provided [param to_point] on the navigation [param region].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2056183332)
	@:hash_compatibility(null)
	@:nativeName("region_get_closest_point")
	public static function region_get_closest_point(region:godot.RID, to_point:godot.Vector3):godot.Vector3;
	/**
		Returns the navigation mesh surface normal closest to the provided [param to_point] on the navigation [param region].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2056183332)
	@:hash_compatibility(null)
	@:nativeName("region_get_closest_point_normal")
	public static function region_get_closest_point_normal(region:godot.RID, to_point:godot.Vector3):godot.Vector3;
	/**
		Returns a random position picked from all region polygons with matching [param navigation_layers].
		If [param uniformly] is [code]true[/code], all region polygons and faces are weighted by their surface area (slower).
		If [param uniformly] is [code]false[/code], just a random polygon and face is picked (faster).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(722801526)
	@:hash_compatibility(null)
	@:nativeName("region_get_random_point")
	@:argMeta(1, ":meta"("uint32"))
	public static function region_get_random_point(region:godot.RID, @:meta("uint32") navigation_layers:Int, uniformly:Bool):godot.Vector3;
	/**
		Returns the axis-aligned bounding box for the [param region]'s transformed navigation mesh.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(974181306)
	@:hash_compatibility(null)
	@:nativeName("region_get_bounds")
	public static function region_get_bounds(region:godot.RID):godot.AABB;
	/**
		Create a new link between two positions on a map.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("link_create")
	public static function link_create():godot.RID;
	/**
		Returns the current iteration ID of the navigation link. Every time the navigation link changes and synchronizes, the iteration ID increases. An iteration ID of [code]0[/code] means the navigation link has never synchronized.
		[b]Note:[/b] The iteration ID will wrap around to [code]1[/code] after reaching its range limit.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("link_get_iteration_id")
	public static function link_get_iteration_id(link:godot.RID):Int;
	/**
		Sets the navigation map [RID] for the link.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("link_set_map")
	public static function link_set_map(link:godot.RID, map:godot.RID):Void;
	/**
		Returns the navigation map [RID] the requested [param link] is currently assigned to.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("link_get_map")
	public static function link_get_map(link:godot.RID):godot.RID;
	/**
		If [param enabled] is [code]true[/code], the specified [param link] will contribute to its current navigation map.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("link_set_enabled")
	public static function link_set_enabled(link:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the specified [param link] is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("link_get_enabled")
	public static function link_get_enabled(link:godot.RID):Bool;
	/**
		Sets whether this [param link] can be travelled in both directions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("link_set_bidirectional")
	public static function link_set_bidirectional(link:godot.RID, bidirectional:Bool):Void;
	/**
		Returns whether this [param link] can be travelled in both directions.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("link_is_bidirectional")
	public static function link_is_bidirectional(link:godot.RID):Bool;
	/**
		Set the links's navigation layers. This allows selecting links from a path request (when using [method NavigationServer3D.map_get_path]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("link_set_navigation_layers")
	@:argMeta(1, ":meta"("uint32"))
	public static function link_set_navigation_layers(link:godot.RID, @:meta("uint32") navigation_layers:Int):Void;
	/**
		Returns the navigation layers for this [param link].
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("link_get_navigation_layers")
	public static function link_get_navigation_layers(link:godot.RID):Int;
	/**
		Sets the entry position for this [param link].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("link_set_start_position")
	public static function link_set_start_position(link:godot.RID, position:godot.Vector3):Void;
	/**
		Returns the starting position of this [param link].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("link_get_start_position")
	public static function link_get_start_position(link:godot.RID):godot.Vector3;
	/**
		Sets the exit position for the [param link].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("link_set_end_position")
	public static function link_set_end_position(link:godot.RID, position:godot.Vector3):Void;
	/**
		Returns the ending position of this [param link].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("link_get_end_position")
	public static function link_get_end_position(link:godot.RID):godot.Vector3;
	/**
		Sets the [param enter_cost] for this [param link].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("link_set_enter_cost")
	@:argMeta(1, ":meta"("float"))
	public static function link_set_enter_cost(link:godot.RID, @:meta("float") enter_cost:Float):Void;
	/**
		Returns the enter cost of this [param link].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("link_get_enter_cost")
	public static function link_get_enter_cost(link:godot.RID):Float;
	/**
		Sets the [param travel_cost] for this [param link].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("link_set_travel_cost")
	@:argMeta(1, ":meta"("float"))
	public static function link_set_travel_cost(link:godot.RID, @:meta("float") travel_cost:Float):Void;
	/**
		Returns the travel cost of this [param link].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("link_get_travel_cost")
	public static function link_get_travel_cost(link:godot.RID):Float;
	/**
		Set the [code]ObjectID[/code] of the object which manages this link.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("link_set_owner_id")
	@:argMeta(1, ":meta"("uint64"))
	public static function link_set_owner_id(link:godot.RID, @:meta("uint64") owner_id:Int):Void;
	/**
		Returns the [code]ObjectID[/code] of the object which manages this link.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("link_get_owner_id")
	public static function link_get_owner_id(link:godot.RID):Int;
	/**
		Creates the agent.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("agent_create")
	public static function agent_create():godot.RID;
	/**
		If [param enabled] is [code]true[/code], the provided [param agent] calculates avoidance.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("agent_set_avoidance_enabled")
	public static function agent_set_avoidance_enabled(agent:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the provided [param agent] has avoidance enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("agent_get_avoidance_enabled")
	public static function agent_get_avoidance_enabled(agent:godot.RID):Bool;
	/**
		Sets if the agent uses the 2D avoidance or the 3D avoidance while avoidance is enabled.
		If [code]true[/code] the agent calculates avoidance velocities in 3D for the xyz-axis, e.g. for games that take place in air, underwater or space. The 3D using agent only avoids other 3D avoidance using agent's. The 3D using agent only reacts to radius based avoidance obstacles. The 3D using agent ignores any vertices based obstacles. The 3D using agent only avoids other 3D using agent's.
		If [code]false[/code] the agent calculates avoidance velocities in 2D along the xz-axis ignoring the y-axis. The 2D using agent only avoids other 2D avoidance using agent's. The 2D using agent reacts to radius avoidance obstacles. The 2D using agent reacts to vertices based avoidance obstacles. The 2D using agent only avoids other 2D using agent's. 2D using agents will ignore other 2D using agents or obstacles that are below their current position or above their current position including the agents height in 2D avoidance.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("agent_set_use_3d_avoidance")
	public static function agent_set_use_3d_avoidance(agent:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the provided [param agent] uses avoidance in 3D space Vector3(x,y,z) instead of horizontal 2D Vector2(x,y) / Vector3(x,0.0,z).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("agent_get_use_3d_avoidance")
	public static function agent_get_use_3d_avoidance(agent:godot.RID):Bool;
	/**
		Puts the agent in the map.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("agent_set_map")
	public static function agent_set_map(agent:godot.RID, map:godot.RID):Void;
	/**
		Returns the navigation map [RID] the requested [param agent] is currently assigned to.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("agent_get_map")
	public static function agent_get_map(agent:godot.RID):godot.RID;
	/**
		If [param paused] is [code]true[/code] the specified [param agent] will not be processed. For example, it will not calculate avoidance velocities or receive avoidance callbacks.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("agent_set_paused")
	public static function agent_set_paused(agent:godot.RID, paused:Bool):Void;
	/**
		Returns [code]true[/code] if the specified [param agent] is paused.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("agent_get_paused")
	public static function agent_get_paused(agent:godot.RID):Bool;
	/**
		Sets the maximum distance to other agents this agent takes into account in the navigation. The larger this number, the longer the running time of the simulation. If the number is too low, the simulation will not be safe.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("agent_set_neighbor_distance")
	@:argMeta(1, ":meta"("float"))
	public static function agent_set_neighbor_distance(agent:godot.RID, @:meta("float") distance:Float):Void;
	/**
		Returns the maximum distance to other agents the specified [param agent] takes into account in the navigation.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("agent_get_neighbor_distance")
	public static function agent_get_neighbor_distance(agent:godot.RID):Float;
	/**
		Sets the maximum number of other agents the agent takes into account in the navigation. The larger this number, the longer the running time of the simulation. If the number is too low, the simulation will not be safe.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("agent_set_max_neighbors")
	@:argMeta(1, ":meta"("int32"))
	public static function agent_set_max_neighbors(agent:godot.RID, @:meta("int32") count:Int):Void;
	/**
		Returns the maximum number of other agents the specified [param agent] takes into account in the navigation.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("agent_get_max_neighbors")
	public static function agent_get_max_neighbors(agent:godot.RID):Int;
	/**
		The minimal amount of time for which the agent's velocities that are computed by the simulation are safe with respect to other agents. The larger this number, the sooner this agent will respond to the presence of other agents, but the less freedom this agent has in choosing its velocities. A too high value will slow down agents movement considerably. Must be positive.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("agent_set_time_horizon_agents")
	@:argMeta(1, ":meta"("float"))
	public static function agent_set_time_horizon_agents(agent:godot.RID, @:meta("float") time_horizon:Float):Void;
	/**
		Returns the minimal amount of time for which the specified [param agent]'s velocities that are computed by the simulation are safe with respect to other agents.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("agent_get_time_horizon_agents")
	public static function agent_get_time_horizon_agents(agent:godot.RID):Float;
	/**
		The minimal amount of time for which the agent's velocities that are computed by the simulation are safe with respect to static avoidance obstacles. The larger this number, the sooner this agent will respond to the presence of static avoidance obstacles, but the less freedom this agent has in choosing its velocities. A too high value will slow down agents movement considerably. Must be positive.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("agent_set_time_horizon_obstacles")
	@:argMeta(1, ":meta"("float"))
	public static function agent_set_time_horizon_obstacles(agent:godot.RID, @:meta("float") time_horizon:Float):Void;
	/**
		Returns the minimal amount of time for which the specified [param agent]'s velocities that are computed by the simulation are safe with respect to static avoidance obstacles.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("agent_get_time_horizon_obstacles")
	public static function agent_get_time_horizon_obstacles(agent:godot.RID):Float;
	/**
		Sets the radius of the agent.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("agent_set_radius")
	@:argMeta(1, ":meta"("float"))
	public static function agent_set_radius(agent:godot.RID, @:meta("float") radius:Float):Void;
	/**
		Returns the radius of the specified [param agent].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("agent_get_radius")
	public static function agent_get_radius(agent:godot.RID):Float;
	/**
		Updates the provided [param agent] [param height].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("agent_set_height")
	@:argMeta(1, ":meta"("float"))
	public static function agent_set_height(agent:godot.RID, @:meta("float") height:Float):Void;
	/**
		Returns the [code]height[/code] of the specified [param agent].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("agent_get_height")
	public static function agent_get_height(agent:godot.RID):Float;
	/**
		Sets the maximum speed of the agent. Must be positive.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("agent_set_max_speed")
	@:argMeta(1, ":meta"("float"))
	public static function agent_set_max_speed(agent:godot.RID, @:meta("float") max_speed:Float):Void;
	/**
		Returns the maximum speed of the specified [param agent].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("agent_get_max_speed")
	public static function agent_get_max_speed(agent:godot.RID):Float;
	/**
		Replaces the internal velocity in the collision avoidance simulation with [param velocity] for the specified [param agent]. When an agent is teleported to a new position this function should be used in the same frame. If called frequently this function can get agents stuck.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("agent_set_velocity_forced")
	public static function agent_set_velocity_forced(agent:godot.RID, velocity:godot.Vector3):Void;
	/**
		Sets [param velocity] as the new wanted velocity for the specified [param agent]. The avoidance simulation will try to fulfill this velocity if possible but will modify it to avoid collision with other agent's and obstacles. When an agent is teleported to a new position use [method agent_set_velocity_forced] as well to reset the internal simulation velocity.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("agent_set_velocity")
	public static function agent_set_velocity(agent:godot.RID, velocity:godot.Vector3):Void;
	/**
		Returns the velocity of the specified [param agent].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("agent_get_velocity")
	public static function agent_get_velocity(agent:godot.RID):godot.Vector3;
	/**
		Sets the position of the agent in world space.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("agent_set_position")
	public static function agent_set_position(agent:godot.RID, position:godot.Vector3):Void;
	/**
		Returns the position of the specified [param agent] in world space.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("agent_get_position")
	public static function agent_get_position(agent:godot.RID):godot.Vector3;
	/**
		Returns [code]true[/code] if the map got changed the previous frame.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("agent_is_map_changed")
	public static function agent_is_map_changed(agent:godot.RID):Bool;
	/**
		Sets the callback [Callable] that gets called after each avoidance processing step for the [param agent]. The calculated [code]safe_velocity[/code] will be dispatched with a signal to the object just before the physics calculations.
		[b]Note:[/b] Created callbacks are always processed independently of the SceneTree state as long as the agent is on a navigation map and not freed. To disable the dispatch of a callback from an agent use [method agent_set_avoidance_callback] again with an empty [Callable].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3379118538.)
	@:hash_compatibility(null)
	@:nativeName("agent_set_avoidance_callback")
	public static function agent_set_avoidance_callback(agent:godot.RID, callback:godot.Callable):Void;
	/**
		Return [code]true[/code] if the specified [param agent] has an avoidance callback.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("agent_has_avoidance_callback")
	public static function agent_has_avoidance_callback(agent:godot.RID):Bool;
	/**
		Set the agent's [code]avoidance_layers[/code] bitmask.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("agent_set_avoidance_layers")
	@:argMeta(1, ":meta"("uint32"))
	public static function agent_set_avoidance_layers(agent:godot.RID, @:meta("uint32") layers:Int):Void;
	/**
		Returns the [code]avoidance_layers[/code] bitmask of the specified [param agent].
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("agent_get_avoidance_layers")
	public static function agent_get_avoidance_layers(agent:godot.RID):Int;
	/**
		Set the agent's [code]avoidance_mask[/code] bitmask.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("agent_set_avoidance_mask")
	@:argMeta(1, ":meta"("uint32"))
	public static function agent_set_avoidance_mask(agent:godot.RID, @:meta("uint32") mask:Int):Void;
	/**
		Returns the [code]avoidance_mask[/code] bitmask of the specified [param agent].
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("agent_get_avoidance_mask")
	public static function agent_get_avoidance_mask(agent:godot.RID):Int;
	/**
		Set the agent's [code]avoidance_priority[/code] with a [param priority] between 0.0 (lowest priority) to 1.0 (highest priority).
		The specified [param agent] does not adjust the velocity for other agents that would match the [code]avoidance_mask[/code] but have a lower [code]avoidance_priority[/code]. This in turn makes the other agents with lower priority adjust their velocities even more to avoid collision with this agent.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("agent_set_avoidance_priority")
	@:argMeta(1, ":meta"("float"))
	public static function agent_set_avoidance_priority(agent:godot.RID, @:meta("float") priority:Float):Void;
	/**
		Returns the [code]avoidance_priority[/code] of the specified [param agent].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("agent_get_avoidance_priority")
	public static function agent_get_avoidance_priority(agent:godot.RID):Float;
	/**
		Creates a new obstacle.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("obstacle_create")
	public static function obstacle_create():godot.RID;
	/**
		If [param enabled] is [code]true[/code], the provided [param obstacle] affects avoidance using agents.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_avoidance_enabled")
	public static function obstacle_set_avoidance_enabled(obstacle:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the provided [param obstacle] has avoidance enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_avoidance_enabled")
	public static function obstacle_get_avoidance_enabled(obstacle:godot.RID):Bool;
	/**
		Sets if the [param obstacle] uses the 2D avoidance or the 3D avoidance while avoidance is enabled.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_use_3d_avoidance")
	public static function obstacle_set_use_3d_avoidance(obstacle:godot.RID, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the provided [param obstacle] uses avoidance in 3D space Vector3(x,y,z) instead of horizontal 2D Vector2(x,y) / Vector3(x,0.0,z).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_use_3d_avoidance")
	public static function obstacle_get_use_3d_avoidance(obstacle:godot.RID):Bool;
	/**
		Assigns the [param obstacle] to a navigation map.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_map")
	public static function obstacle_set_map(obstacle:godot.RID, map:godot.RID):Void;
	/**
		Returns the navigation map [RID] the requested [param obstacle] is currently assigned to.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_map")
	public static function obstacle_get_map(obstacle:godot.RID):godot.RID;
	/**
		If [param paused] is [code]true[/code] the specified [param obstacle] will not be processed. For example, it will no longer affect avoidance velocities.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_paused")
	public static function obstacle_set_paused(obstacle:godot.RID, paused:Bool):Void;
	/**
		Returns [code]true[/code] if the specified [param obstacle] is paused.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_paused")
	public static function obstacle_get_paused(obstacle:godot.RID):Bool;
	/**
		Sets the radius of the dynamic obstacle.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_radius")
	@:argMeta(1, ":meta"("float"))
	public static function obstacle_set_radius(obstacle:godot.RID, @:meta("float") radius:Float):Void;
	/**
		Returns the radius of the specified dynamic [param obstacle].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_radius")
	public static function obstacle_get_radius(obstacle:godot.RID):Float;
	/**
		Sets the [param height] for the [param obstacle]. In 3D agents will ignore obstacles that are above or below them while using 2D avoidance.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_height")
	@:argMeta(1, ":meta"("float"))
	public static function obstacle_set_height(obstacle:godot.RID, @:meta("float") height:Float):Void;
	/**
		Returns the [code]height[/code] of the specified [param obstacle].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_height")
	public static function obstacle_get_height(obstacle:godot.RID):Float;
	/**
		Sets [param velocity] of the dynamic [param obstacle]. Allows other agents to better predict the movement of the dynamic obstacle. Only works in combination with the radius of the obstacle.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_velocity")
	public static function obstacle_set_velocity(obstacle:godot.RID, velocity:godot.Vector3):Void;
	/**
		Returns the velocity of the specified dynamic [param obstacle].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_velocity")
	public static function obstacle_get_velocity(obstacle:godot.RID):godot.Vector3;
	/**
		Updates the [param position] in world space for the [param obstacle].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_position")
	public static function obstacle_set_position(obstacle:godot.RID, position:godot.Vector3):Void;
	/**
		Returns the position of the specified [param obstacle] in world space.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_position")
	public static function obstacle_get_position(obstacle:godot.RID):godot.Vector3;
	/**
		Sets the outline vertices for the obstacle. If the vertices are winded in clockwise order agents will be pushed in by the obstacle, else they will be pushed out.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4030257846.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_vertices")
	public static function obstacle_set_vertices(obstacle:godot.RID, vertices:godot.PackedVector3Array):Void;
	/**
		Returns the outline vertices for the specified [param obstacle].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(808965560)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_vertices")
	public static function obstacle_get_vertices(obstacle:godot.RID):godot.PackedVector3Array;
	/**
		Set the obstacles's [code]avoidance_layers[/code] bitmask.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_set_avoidance_layers")
	@:argMeta(1, ":meta"("uint32"))
	public static function obstacle_set_avoidance_layers(obstacle:godot.RID, @:meta("uint32") layers:Int):Void;
	/**
		Returns the [code]avoidance_layers[/code] bitmask of the specified [param obstacle].
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("obstacle_get_avoidance_layers")
	public static function obstacle_get_avoidance_layers(obstacle:godot.RID):Int;
	/**
		Parses the [SceneTree] for source geometry according to the properties of [param navigation_mesh]. Updates the provided [param source_geometry_data] resource with the resulting data. The resource can then be used to bake a navigation mesh with [method bake_from_source_geometry_data]. After the process is finished the optional [param callback] will be called.
		[b]Note:[/b] This function needs to run on the main thread or with a deferred call as the SceneTree is not thread-safe.
		[b]Performance:[/b] While convenient, reading data arrays from [Mesh] resources can affect the frame rate negatively. The data needs to be received from the GPU, stalling the [RenderingServer] in the process. For performance prefer the use of e.g. collision shapes or creating the data arrays entirely in code.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3172802542.)
	@:hash_compatibility([3703028813., 685862123])
	@:nativeName("parse_source_geometry_data")
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	public static function parse_source_geometry_data(navigation_mesh:godot.NavigationMesh, source_geometry_data:godot.NavigationMeshSourceGeometryData3D, root_node:godot.Node, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable):Void;
	/**
		Bakes the provided [param navigation_mesh] with the data from the provided [param source_geometry_data]. After the process is finished the optional [param callback] will be called.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286748856)
	@:hash_compatibility([3669016597., 2469318639.])
	@:nativeName("bake_from_source_geometry_data")
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	public static function bake_from_source_geometry_data(navigation_mesh:godot.NavigationMesh, source_geometry_data:godot.NavigationMeshSourceGeometryData3D, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable):Void;
	/**
		Bakes the provided [param navigation_mesh] with the data from the provided [param source_geometry_data] as an async task running on a background thread. After the process is finished the optional [param callback] will be called.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286748856)
	@:hash_compatibility([3669016597., 2469318639.])
	@:nativeName("bake_from_source_geometry_data_async")
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	public static function bake_from_source_geometry_data_async(navigation_mesh:godot.NavigationMesh, source_geometry_data:godot.NavigationMeshSourceGeometryData3D, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable):Void;
	/**
		Returns [code]true[/code] when the provided navigation mesh is being baked on a background thread.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3142026141.)
	@:hash_compatibility(null)
	@:nativeName("is_baking_navigation_mesh")
	public static function is_baking_navigation_mesh(navigation_mesh:godot.NavigationMesh):Bool;
	/**
		Creates a new source geometry parser. If a [Callable] is set for the parser with [method source_geometry_parser_set_callback] the callback will be called for every single node that gets parsed whenever [method parse_source_geometry_data] is used.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("source_geometry_parser_create")
	public static function source_geometry_parser_create():godot.RID;
	/**
		Sets the [param callback] [Callable] for the specific source geometry [param parser]. The [Callable] will receive a call with the following parameters:
		- [code]navigation_mesh[/code] - The [NavigationMesh] reference used to define the parse settings. Do NOT edit or add directly to the navigation mesh.
		- [code]source_geometry_data[/code] - The [NavigationMeshSourceGeometryData3D] reference. Add custom source geometry for navigation mesh baking to this object.
		- [code]node[/code] - The [Node] that is parsed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3379118538.)
	@:hash_compatibility(null)
	@:nativeName("source_geometry_parser_set_callback")
	public static function source_geometry_parser_set_callback(parser:godot.RID, callback:godot.Callable):Void;
	/**
		Returns a simplified version of [param path] with less critical path points removed. The simplification amount is in worlds units and controlled by [param epsilon]. The simplification uses a variant of Ramer-Douglas-Peucker algorithm for curve point decimation.
		Path simplification can be helpful to mitigate various path following issues that can arise with certain agent types and script behaviors. E.g. "steering" agents or avoidance in "open fields".
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2344122170.)
	@:hash_compatibility(null)
	@:nativeName("simplify_path")
	@:argMeta(1, ":meta"("float"))
	public static function simplify_path(path:godot.PackedVector3Array, @:meta("float") epsilon:Float):godot.PackedVector3Array;
	/**
		Destroys the given RID.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("free_rid")
	public static function free_rid(rid:godot.RID):Void;
	/**
		Control activation of this server.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_active")
	public static function set_active(active:Bool):Void;
	/**
		If [code]true[/code] enables debug mode on the NavigationServer.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_enabled")
	public static function set_debug_enabled(enabled:Bool):Void;
	/**
		Returns [code]true[/code] when the NavigationServer has debug enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_debug_enabled")
	public static function get_debug_enabled():Bool;
	/**
		Returns information about the current state of the NavigationServer.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1938440894)
	@:hash_compatibility(null)
	@:nativeName("get_process_info")
	public static function get_process_info(process_info:godot.NavigationServer3D_ProcessInfo):Int;
	/**
		Signal arguments: (map: RID)
		
		Emitted when a navigation map is updated, when a region moves or is modified.
	**/
	@:signal
	@:nativeName("map_changed")
	@:signal_arg(0, "map", "RID")
	public static var map_changed : godot.Signal;
	/**
		Emitted when navigation debug settings are changed. Only available in debug builds.
	**/
	@:signal
	@:nativeName("navigation_debug_changed")
	public static var navigation_debug_changed : godot.Signal;
	/**
		Emitted when avoidance debug settings are changed. Only available in debug builds.
	**/
	@:signal
	@:nativeName("avoidance_debug_changed")
	public static var avoidance_debug_changed : godot.Signal;
}