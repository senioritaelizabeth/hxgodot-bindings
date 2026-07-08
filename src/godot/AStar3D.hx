/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A* (A star) is a computer algorithm used in pathfinding and graph traversal, the process of plotting short paths among vertices (points), passing through a given set of edges (segments). It enjoys widespread use due to its performance and accuracy. Godot's A* implementation uses points in 3D space and Euclidean distances by default.
	You must add points manually with [method add_point] and create segments manually with [method connect_points]. Once done, you can test if there is a path between two points with the [method are_points_connected] function, get a path containing indices by [method get_id_path], or one containing actual coordinates with [method get_point_path].
	It is also possible to use non-Euclidean distances. To do so, create a script that extends [AStar3D] and override the methods [method _compute_cost] and [method _estimate_cost]. Both should take two point IDs and return the distance between the corresponding points.
	[b]Example:[/b] Use Manhattan distance instead of Euclidean distance:
	[codeblocks]
	[gdscript]
	class_name MyAStar3D
	extends AStar3D
	
	func _compute_cost(u, v):
		var u_pos = get_point_position(u)
		var v_pos = get_point_position(v)
		return abs(u_pos.x - v_pos.x) + abs(u_pos.y - v_pos.y) + abs(u_pos.z - v_pos.z)
	
	func _estimate_cost(u, v):
		var u_pos = get_point_position(u)
		var v_pos = get_point_position(v)
		return abs(u_pos.x - v_pos.x) + abs(u_pos.y - v_pos.y) + abs(u_pos.z - v_pos.z)
	[/gdscript]
	[csharp]
	using Godot;
	
	[GlobalClass]
	public partial class MyAStar3D : AStar3D
	{
		public override float _ComputeCost(long fromId, long toId)
		{
			Vector3 fromPoint = GetPointPosition(fromId);
			Vector3 toPoint = GetPointPosition(toId);
	
			return Mathf.Abs(fromPoint.X - toPoint.X) + Mathf.Abs(fromPoint.Y - toPoint.Y) + Mathf.Abs(fromPoint.Z - toPoint.Z);
		}
	
		public override float _EstimateCost(long fromId, long toId)
		{
			Vector3 fromPoint = GetPointPosition(fromId);
			Vector3 toPoint = GetPointPosition(toId);
			return Mathf.Abs(fromPoint.X - toPoint.X) + Mathf.Abs(fromPoint.Y - toPoint.Y) + Mathf.Abs(fromPoint.Z - toPoint.Z);
		}
	}
	[/csharp]
	[/codeblocks]
	[method _estimate_cost] should return a lower bound of the distance, i.e. [code]_estimate_cost(u, v) <= _compute_cost(u, v)[/code]. This serves as a hint to the algorithm because the custom [method _compute_cost] might be computation-heavy. If this is not the case, make [method _estimate_cost] return the same value as [method _compute_cost] to provide the algorithm with the most accurate information.
	If the default [method _estimate_cost] and [method _compute_cost] methods are used, or if the supplied [method _estimate_cost] method returns a lower bound of the cost, then the paths returned by A* will be the lowest-cost paths. Here, the cost of a path equals the sum of the [method _compute_cost] results of all segments in the path multiplied by the [code]weight_scale[/code]s of the endpoints of the respective segments. If the default methods are used and the [code]weight_scale[/code]s of all points are set to [code]1.0[/code], then this equals the sum of Euclidean distances of all segments in the path.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AStar3D extends godot.RefCounted {
	public function new();
#if use_properties
	/**
		If [code]true[/code] enables the filtering of neighbors via [method _filter_neighbor].
	**/
	@:index(null)
	@:getter("is_neighbor_filter_enabled")
	@:setter("set_neighbor_filter_enabled")
	public var neighbor_filter_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code] enables the filtering of neighbors via [method _filter_neighbor].
	**/
	@:index(null)
	@:getter("is_neighbor_filter_enabled")
	@:setter("set_neighbor_filter_enabled")
	public var neighbor_filter_enabled : Bool;
#end
	/**
		Called when neighboring point enters processing and if [member neighbor_filter_enabled] is [code]true[/code]. If [code]true[/code] is returned the point will not be processed.
		Note that this function is hidden in the default [AStar3D] class.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2522259332.)
	@:hash_compatibility(null)
	@:nativeName("_filter_neighbor")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	public function _filter_neighbor(@:meta("int64") from_id:Int, @:meta("int64") neighbor_id:Int):Bool;
	/**
		Called when estimating the cost between a point and the path's ending point.
		Note that this function is hidden in the default [AStar3D] class.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("_estimate_cost")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	public function _estimate_cost(@:meta("int64") from_id:Int, @:meta("int64") end_id:Int):Float;
	/**
		Called when computing the cost between two connected points.
		Note that this function is hidden in the default [AStar3D] class.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("_compute_cost")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	public function _compute_cost(@:meta("int64") from_id:Int, @:meta("int64") to_id:Int):Float;
	/**
		Returns the next available point ID with no point associated to it.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_available_point_id")
	public function get_available_point_id():Int;
	/**
		Adds a new point at the given position with the given identifier. The [param id] must be 0 or larger, and the [param weight_scale] must be 0.0 or greater.
		The [param weight_scale] is multiplied by the result of [method _compute_cost] when determining the overall cost of traveling across a segment from a neighboring point to this point. Thus, all else being equal, the algorithm prefers points with lower [param weight_scale]s to form a path.
		[codeblocks]
		[gdscript]
		var astar = AStar3D.new()
		astar.add_point(1, Vector3(1, 0, 0), 4) # Adds the point (1, 0, 0) with weight_scale 4 and id 1
		[/gdscript]
		[csharp]
		var astar = new AStar3D();
		astar.AddPoint(1, new Vector3(1, 0, 0), 4); // Adds the point (1, 0, 0) with weight_scale 4 and id 1
		[/csharp]
		[/codeblocks]
		If there already exists a point for the given [param id], its position and weight scale are updated to the given values.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1038703438)
	@:hash_compatibility([2920922839.])
	@:nativeName("add_point")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("1.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("1.0")) #end
	public function add_point(@:meta("int64") id:Int, position:godot.Vector3, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end weight_scale:Float = 1.):Void;
	/**
		Returns the position of the point associated with the given [param id].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_point_position")
	@:argMeta(0, ":meta"("int64"))
	public function get_point_position(@:meta("int64") id:Int):godot.Vector3;
	/**
		Sets the [param position] for the point with the given [param id].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1530502735)
	@:hash_compatibility(null)
	@:nativeName("set_point_position")
	@:argMeta(0, ":meta"("int64"))
	public function set_point_position(@:meta("int64") id:Int, position:godot.Vector3):Void;
	/**
		Returns the weight scale of the point associated with the given [param id].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_point_weight_scale")
	@:argMeta(0, ":meta"("int64"))
	public function get_point_weight_scale(@:meta("int64") id:Int):Float;
	/**
		Sets the [param weight_scale] for the point with the given [param id]. The [param weight_scale] is multiplied by the result of [method _compute_cost] when determining the overall cost of traveling across a segment from a neighboring point to this point.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_point_weight_scale")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("float"))
	public function set_point_weight_scale(@:meta("int64") id:Int, @:meta("float") weight_scale:Float):Void;
	/**
		Removes the point associated with the given [param id] from the points pool.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("remove_point")
	@:argMeta(0, ":meta"("int64"))
	public function remove_point(@:meta("int64") id:Int):Void;
	/**
		Returns whether a point associated with the given [param id] exists.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("has_point")
	@:argMeta(0, ":meta"("int64"))
	public function has_point(@:meta("int64") id:Int):Bool;
	/**
		Returns an array with the IDs of the points that form the connection with the given point.
		[codeblocks]
		[gdscript]
		var astar = AStar3D.new()
		astar.add_point(1, Vector3(0, 0, 0))
		astar.add_point(2, Vector3(0, 1, 0))
		astar.add_point(3, Vector3(1, 1, 0))
		astar.add_point(4, Vector3(2, 0, 0))
		
		astar.connect_points(1, 2, true)
		astar.connect_points(1, 3, true)
		
		var neighbors = astar.get_point_connections(1) # Returns [2, 3]
		[/gdscript]
		[csharp]
		var astar = new AStar3D();
		astar.AddPoint(1, new Vector3(0, 0, 0));
		astar.AddPoint(2, new Vector3(0, 1, 0));
		astar.AddPoint(3, new Vector3(1, 1, 0));
		astar.AddPoint(4, new Vector3(2, 0, 0));
		astar.ConnectPoints(1, 2, true);
		astar.ConnectPoints(1, 3, true);
		
		long[] neighbors = astar.GetPointConnections(1); // Returns [2, 3]
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2865087369.)
	@:hash_compatibility(null)
	@:nativeName("get_point_connections")
	@:argMeta(0, ":meta"("int64"))
	public function get_point_connections(@:meta("int64") id:Int):godot.PackedInt64Array;
	/**
		Returns an array of all point IDs.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3851388692.)
	@:hash_compatibility(null)
	@:nativeName("get_point_ids")
	public function get_point_ids():godot.PackedInt64Array;
	/**
		Disables or enables the specified point for pathfinding. Useful for making a temporary obstacle.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(972357352)
	@:hash_compatibility([4023243586.])
	@:nativeName("set_point_disabled")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function set_point_disabled(@:meta("int64") id:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end disabled:Bool = true):Void;
	/**
		Returns whether a point is disabled or not for pathfinding. By default, all points are enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_point_disabled")
	@:argMeta(0, ":meta"("int64"))
	public function is_point_disabled(@:meta("int64") id:Int):Bool;
#if use_properties
	public extern inline function set_neighbor_filter_enabled(v: Bool): Bool {
		set_neighbor_filter_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_neighbor_filter_enabled")
	@:native("set_neighbor_filter_enabled")
	public function set_neighbor_filter_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_neighbor_filter_enabled")
	public function set_neighbor_filter_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_neighbor_filter_enabled")
	@:native("is_neighbor_filter_enabled")
	public function get_neighbor_filter_enabled():Bool;
	/**
		Creates a segment between the given points. If [param bidirectional] is [code]false[/code], only movement from [param id] to [param to_id] is allowed, not the reverse direction.
		[codeblocks]
		[gdscript]
		var astar = AStar3D.new()
		astar.add_point(1, Vector3(1, 1, 0))
		astar.add_point(2, Vector3(0, 5, 0))
		astar.connect_points(1, 2, false)
		[/gdscript]
		[csharp]
		var astar = new AStar3D();
		astar.AddPoint(1, new Vector3(1, 1, 0));
		astar.AddPoint(2, new Vector3(0, 5, 0));
		astar.ConnectPoints(1, 2, false);
		[/csharp]
		[/codeblocks]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3710494224.)
	@:hash_compatibility([3785370599.])
	@:nativeName("connect_points")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	public function connect_points(@:meta("int64") id:Int, @:meta("int64") to_id:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end bidirectional:Bool = true):Void;
	/**
		Deletes the segment between the given points. If [param bidirectional] is [code]false[/code], only movement from [param id] to [param to_id] is prevented, and a unidirectional segment possibly remains.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3710494224.)
	@:hash_compatibility([3785370599.])
	@:nativeName("disconnect_points")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	public function disconnect_points(@:meta("int64") id:Int, @:meta("int64") to_id:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end bidirectional:Bool = true):Void;
	/**
		Returns whether the two given points are directly connected by a segment. If [param bidirectional] is [code]false[/code], returns whether movement from [param id] to [param to_id] is possible through this segment.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2288175859.)
	@:hash_compatibility([4063588998.])
	@:nativeName("are_points_connected")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	public function are_points_connected(@:meta("int64") id:Int, @:meta("int64") to_id:Int, @:default_value("true") #if gdscript @:noNullPad("true") #end bidirectional:Bool = true):Bool;
	/**
		Returns the number of points currently in the points pool.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_point_count")
	public function get_point_count():Int;
	/**
		Returns the capacity of the structure backing the points, useful in conjunction with [method reserve_space].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_point_capacity")
	public function get_point_capacity():Int;
	/**
		Reserves space internally for [param num_nodes] points. Useful if you're adding a known large number of points at once, such as points on a grid.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("reserve_space")
	@:argMeta(0, ":meta"("int64"))
	public function reserve_space(@:meta("int64") num_nodes:Int):Void;
	/**
		Clears all the points and segments.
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
		Returns the ID of the closest point to [param to_position], optionally taking disabled points into account. Returns [code]-1[/code] if there are no points in the points pool.
		[b]Note:[/b] If several points are the closest to [param to_position], the one with the smallest ID will be returned, ensuring a deterministic result.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3241074317.)
	@:hash_compatibility(null)
	@:nativeName("get_closest_point")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public function get_closest_point(to_position:godot.Vector3, @:default_value("false") #if gdscript @:noNullPad("false") #end include_disabled:Bool = false):Int;
	/**
		Returns the closest position to [param to_position] that resides inside a segment between two connected points.
		[codeblocks]
		[gdscript]
		var astar = AStar3D.new()
		astar.add_point(1, Vector3(0, 0, 0))
		astar.add_point(2, Vector3(0, 5, 0))
		astar.connect_points(1, 2)
		var res = astar.get_closest_position_in_segment(Vector3(3, 3, 0)) # Returns (0, 3, 0)
		[/gdscript]
		[csharp]
		var astar = new AStar3D();
		astar.AddPoint(1, new Vector3(0, 0, 0));
		astar.AddPoint(2, new Vector3(0, 5, 0));
		astar.ConnectPoints(1, 2);
		Vector3 res = astar.GetClosestPositionInSegment(new Vector3(3, 3, 0)); // Returns (0, 3, 0)
		[/csharp]
		[/codeblocks]
		The result is in the segment that goes from [code]y = 0[/code] to [code]y = 5[/code]. It's the closest position in the segment to the given point.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(192990374)
	@:hash_compatibility(null)
	@:nativeName("get_closest_position_in_segment")
	public function get_closest_position_in_segment(to_position:godot.Vector3):godot.Vector3;
	/**
		Returns an array with the points that are in the path found by AStar3D between the given points. The array is ordered from the starting point to the ending point of the path.
		If [param from_id] point is disabled, returns an empty array (even if [code]from_id == to_id[/code]).
		If [param from_id] point is not disabled, there is no valid path to the target, and [param allow_partial_path] is [code]true[/code], returns a path to the point closest to the target that can be reached.
		[b]Note:[/b] This method is not thread-safe; it can only be used from a single [Thread] at a given time. Consider using [Mutex] to ensure exclusive access to one thread to avoid race conditions.
		Additionally, when [param allow_partial_path] is [code]true[/code] and [param to_id] is disabled the search may take an unusually long time to finish.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1562654675)
	@:hash_compatibility([880819742])
	@:nativeName("get_point_path")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function get_point_path(@:meta("int64") from_id:Int, @:meta("int64") to_id:Int, @:default_value("false") #if gdscript @:noNullPad("false") #end allow_partial_path:Bool = false):godot.PackedVector3Array;
	/**
		Returns an array with the IDs of the points that form the path found by AStar3D between the given points. The array is ordered from the starting point to the ending point of the path.
		If [param from_id] point is disabled, returns an empty array (even if [code]from_id == to_id[/code]).
		If [param from_id] point is not disabled, there is no valid path to the target, and [param allow_partial_path] is [code]true[/code], returns a path to the point closest to the target that can be reached.
		[b]Note:[/b] When [param allow_partial_path] is [code]true[/code] and [param to_id] is disabled the search may take an unusually long time to finish.
		[codeblocks]
		[gdscript]
		var astar = AStar3D.new()
		astar.add_point(1, Vector3(0, 0, 0))
		astar.add_point(2, Vector3(0, 1, 0), 1) # Default weight is 1
		astar.add_point(3, Vector3(1, 1, 0))
		astar.add_point(4, Vector3(2, 0, 0))
		
		astar.connect_points(1, 2, false)
		astar.connect_points(2, 3, false)
		astar.connect_points(4, 3, false)
		astar.connect_points(1, 4, false)
		
		var res = astar.get_id_path(1, 3) # Returns [1, 2, 3]
		[/gdscript]
		[csharp]
		var astar = new AStar3D();
		astar.AddPoint(1, new Vector3(0, 0, 0));
		astar.AddPoint(2, new Vector3(0, 1, 0), 1); // Default weight is 1
		astar.AddPoint(3, new Vector3(1, 1, 0));
		astar.AddPoint(4, new Vector3(2, 0, 0));
		astar.ConnectPoints(1, 2, false);
		astar.ConnectPoints(2, 3, false);
		astar.ConnectPoints(4, 3, false);
		astar.ConnectPoints(1, 4, false);
		long[] res = astar.GetIdPath(1, 3); // Returns [1, 2, 3]
		[/csharp]
		[/codeblocks]
		If you change the 2nd point's weight to 3, then the result will be [code][1, 4, 3][/code] instead, because now even though the distance is longer, it's "easier" to get through point 4 than through point 2.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3136199648.)
	@:hash_compatibility([3404614526.])
	@:nativeName("get_id_path")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function get_id_path(@:meta("int64") from_id:Int, @:meta("int64") to_id:Int, @:default_value("false") #if gdscript @:noNullPad("false") #end allow_partial_path:Bool = false):godot.PackedInt64Array;
}