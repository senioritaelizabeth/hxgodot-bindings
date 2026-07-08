/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Provides a set of helper functions to create geometric shapes, compute intersections between shapes, and process various other geometric operations in 2D.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class Geometry2D extends godot.Object {
	/**
		Returns [code]true[/code] if [param point] is inside the circle or if it's located exactly [i]on[/i] the circle's boundary, otherwise returns [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2929491703.)
	@:hash_compatibility(null)
	@:nativeName("is_point_in_circle")
	@:argMeta(2, ":meta"("float"))
	public static function is_point_in_circle(point:godot.Vector2, circle_position:godot.Vector2, @:meta("float") circle_radius:Float):Bool;
	/**
		Given the 2D segment ([param segment_from], [param segment_to]), returns the position on the segment (as a number between 0 and 1) at which the segment hits the circle that is located at position [param circle_position] and has radius [param circle_radius]. If the segment does not intersect the circle, -1 is returned (this is also the case if the line extending the segment would intersect the circle, but the segment does not).
	**/
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1356928167)
	@:hash_compatibility(null)
	@:nativeName("segment_intersects_circle")
	@:argMeta(3, ":meta"("float"))
	public static function segment_intersects_circle(segment_from:godot.Vector2, segment_to:godot.Vector2, circle_position:godot.Vector2, @:meta("float") circle_radius:Float):Float;
	/**
		Checks if two line segments intersect, with line [code]a[/code] between [param from_a] and [param to_a] and line [code]b[/code] between [param from_b] and [param to_b]. If the line segments intersect, the point of intersection is returned as a [Vector2]. If no intersection takes place, [code]null[/code] is returned.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2058025344)
	@:hash_compatibility(null)
	@:nativeName("segment_intersects_segment")
	public static function segment_intersects_segment(from_a:godot.Vector2, to_a:godot.Vector2, from_b:godot.Vector2, to_b:godot.Vector2):Dynamic;
	/**
		Returns the point of intersection between the two lines ([param from_a], [param dir_a]) and ([param from_b], [param dir_b]). Returns a [Vector2], or [code]null[/code] if the lines are parallel.
		[code]from[/code] and [code]dir[/code] are [i]not[/i] endpoints of a line segment or ray but the slope ([code]dir[/code]) and a known point ([code]from[/code]) on that line. To get the intersection between two line segments, use [method segment_intersects_segment].
		[codeblocks]
		[gdscript]
		var from_a = Vector2.ZERO
		var dir_a = Vector2.RIGHT
		var from_b = Vector2.DOWN
		
		# Returns Vector2(1, 0)
		Geometry2D.line_intersects_line(from_a, dir_a, from_b, Vector2(1, -1))
		# Returns Vector2(-1, 0)
		Geometry2D.line_intersects_line(from_a, dir_a, from_b, Vector2(-1, -1))
		# Returns null
		Geometry2D.line_intersects_line(from_a, dir_a, from_b, Vector2.RIGHT)
		[/gdscript]
		[csharp]
		var fromA = Vector2.Zero;
		var dirA = Vector2.Right;
		var fromB = Vector2.Down;
		
		// Returns new Vector2(1, 0)
		Geometry2D.LineIntersectsLine(fromA, dirA, fromB, new Vector2(1, -1));
		// Returns new Vector2(-1, 0)
		Geometry2D.LineIntersectsLine(fromA, dirA, fromB, new Vector2(-1, -1));
		// Returns null
		Geometry2D.LineIntersectsLine(fromA, dirA, fromB, Vector2.Right);
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2058025344)
	@:hash_compatibility(null)
	@:nativeName("line_intersects_line")
	public static function line_intersects_line(from_a:godot.Vector2, dir_a:godot.Vector2, from_b:godot.Vector2, dir_b:godot.Vector2):Dynamic;
	/**
		Given the two 2D segments ([param p1], [param q1]) and ([param p2], [param q2]), finds those two points on the two segments that are closest to each other. Returns a [PackedVector2Array] that contains this point on ([param p1], [param q1]) as well the accompanying point on ([param p2], [param q2]).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3344690961.)
	@:hash_compatibility(null)
	@:nativeName("get_closest_points_between_segments")
	public static function get_closest_points_between_segments(p1:godot.Vector2, q1:godot.Vector2, p2:godot.Vector2, q2:godot.Vector2):godot.PackedVector2Array;
	/**
		Returns the 2D point on the 2D segment ([param s1], [param s2]) that is closest to [param point]. The returned point will always be inside the specified segment.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4172901909.)
	@:hash_compatibility(null)
	@:nativeName("get_closest_point_to_segment")
	public static function get_closest_point_to_segment(point:godot.Vector2, s1:godot.Vector2, s2:godot.Vector2):godot.Vector2;
	/**
		Returns the 2D point on the 2D line defined by ([param s1], [param s2]) that is closest to [param point]. The returned point can be inside the segment ([param s1], [param s2]) or outside of it, i.e. somewhere on the line extending from the segment.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4172901909.)
	@:hash_compatibility(null)
	@:nativeName("get_closest_point_to_segment_uncapped")
	public static function get_closest_point_to_segment_uncapped(point:godot.Vector2, s1:godot.Vector2, s2:godot.Vector2):godot.Vector2;
	/**
		Returns if [param point] is inside the triangle specified by [param a], [param b] and [param c].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025948137)
	@:hash_compatibility(null)
	@:nativeName("point_is_inside_triangle")
	public static function point_is_inside_triangle(point:godot.Vector2, a:godot.Vector2, b:godot.Vector2, c:godot.Vector2):Bool;
	/**
		Returns [code]true[/code] if [param polygon]'s vertices are ordered in clockwise order, otherwise returns [code]false[/code].
		[b]Note:[/b] Assumes a Cartesian coordinate system where [code]+x[/code] is right and [code]+y[/code] is up. If using screen coordinates ([code]+y[/code] is down), the result will need to be flipped (i.e. a [code]true[/code] result will indicate counter-clockwise).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1361156557)
	@:hash_compatibility(null)
	@:nativeName("is_polygon_clockwise")
	public static function is_polygon_clockwise(polygon:godot.PackedVector2Array):Bool;
	/**
		Returns [code]true[/code] if [param point] is inside [param polygon] or if it's located exactly [i]on[/i] polygon's boundary, otherwise returns [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(738277916)
	@:hash_compatibility(null)
	@:nativeName("is_point_in_polygon")
	public static function is_point_in_polygon(point:godot.Vector2, polygon:godot.PackedVector2Array):Bool;
	/**
		Triangulates the polygon specified by the points in [param polygon]. Returns a [PackedInt32Array] where each triangle consists of three consecutive point indices into [param polygon] (i.e. the returned array will have [code]n * 3[/code] elements, with [code]n[/code] being the number of found triangles). Output triangles will always be counter clockwise, and the contour will be flipped if it's clockwise. If the triangulation did not succeed, an empty [PackedInt32Array] is returned.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1389921771)
	@:hash_compatibility(null)
	@:nativeName("triangulate_polygon")
	public static function triangulate_polygon(polygon:godot.PackedVector2Array):godot.PackedInt32Array;
	/**
		Triangulates the area specified by discrete set of [param points] such that no point is inside the circumcircle of any resulting triangle. Returns a [PackedInt32Array] where each triangle consists of three consecutive point indices into [param points] (i.e. the returned array will have [code]n * 3[/code] elements, with [code]n[/code] being the number of found triangles). If the triangulation did not succeed, an empty [PackedInt32Array] is returned.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1389921771)
	@:hash_compatibility(null)
	@:nativeName("triangulate_delaunay")
	public static function triangulate_delaunay(points:godot.PackedVector2Array):godot.PackedInt32Array;
	/**
		Given an array of [Vector2]s, returns the convex hull as a list of points in counterclockwise order. The last point is the same as the first one.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2004331998)
	@:hash_compatibility(null)
	@:nativeName("convex_hull")
	public static function convex_hull(points:godot.PackedVector2Array):godot.PackedVector2Array;
	/**
		Decomposes the [param polygon] into multiple convex hulls and returns an array of [PackedVector2Array].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3982393695.)
	@:hash_compatibility(null)
	@:nativeName("decompose_polygon_in_convex")
	public static function decompose_polygon_in_convex(polygon:godot.PackedVector2Array):Array<godot.PackedVector2Array>;
	/**
		Merges (combines) [param polygon_a] and [param polygon_b] and returns an array of merged polygons. This performs [constant OPERATION_UNION] between polygons.
		The operation may result in an outer polygon (boundary) and multiple inner polygons (holes) produced which could be distinguished by calling [method is_polygon_clockwise].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3637387053.)
	@:hash_compatibility(null)
	@:nativeName("merge_polygons")
	public static function merge_polygons(polygon_a:godot.PackedVector2Array, polygon_b:godot.PackedVector2Array):Array<godot.PackedVector2Array>;
	/**
		Clips [param polygon_a] against [param polygon_b] and returns an array of clipped polygons. This performs [constant OPERATION_DIFFERENCE] between polygons. Returns an empty array if [param polygon_b] completely overlaps [param polygon_a].
		If [param polygon_b] is enclosed by [param polygon_a], returns an outer polygon (boundary) and inner polygon (hole) which could be distinguished by calling [method is_polygon_clockwise].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3637387053.)
	@:hash_compatibility(null)
	@:nativeName("clip_polygons")
	public static function clip_polygons(polygon_a:godot.PackedVector2Array, polygon_b:godot.PackedVector2Array):Array<godot.PackedVector2Array>;
	/**
		Intersects [param polygon_a] with [param polygon_b] and returns an array of intersected polygons. This performs [constant OPERATION_INTERSECTION] between polygons. In other words, returns common area shared by polygons. Returns an empty array if no intersection occurs.
		The operation may result in an outer polygon (boundary) and inner polygon (hole) produced which could be distinguished by calling [method is_polygon_clockwise].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3637387053.)
	@:hash_compatibility(null)
	@:nativeName("intersect_polygons")
	public static function intersect_polygons(polygon_a:godot.PackedVector2Array, polygon_b:godot.PackedVector2Array):Array<godot.PackedVector2Array>;
	/**
		Mutually excludes common area defined by intersection of [param polygon_a] and [param polygon_b] (see [method intersect_polygons]) and returns an array of excluded polygons. This performs [constant OPERATION_XOR] between polygons. In other words, returns all but common area between polygons.
		The operation may result in an outer polygon (boundary) and inner polygon (hole) produced which could be distinguished by calling [method is_polygon_clockwise].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3637387053.)
	@:hash_compatibility(null)
	@:nativeName("exclude_polygons")
	public static function exclude_polygons(polygon_a:godot.PackedVector2Array, polygon_b:godot.PackedVector2Array):Array<godot.PackedVector2Array>;
	/**
		Clips [param polyline] against [param polygon] and returns an array of clipped polylines. This performs [constant OPERATION_DIFFERENCE] between the polyline and the polygon. This operation can be thought of as cutting a line with a closed shape.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3637387053.)
	@:hash_compatibility(null)
	@:nativeName("clip_polyline_with_polygon")
	public static function clip_polyline_with_polygon(polyline:godot.PackedVector2Array, polygon:godot.PackedVector2Array):Array<godot.PackedVector2Array>;
	/**
		Intersects [param polyline] with [param polygon] and returns an array of intersected polylines. This performs [constant OPERATION_INTERSECTION] between the polyline and the polygon. This operation can be thought of as chopping a line with a closed shape.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3637387053.)
	@:hash_compatibility(null)
	@:nativeName("intersect_polyline_with_polygon")
	public static function intersect_polyline_with_polygon(polyline:godot.PackedVector2Array, polygon:godot.PackedVector2Array):Array<godot.PackedVector2Array>;
	/**
		Inflates or deflates [param polygon] by [param delta] units (pixels). If [param delta] is positive, makes the polygon grow outward. If [param delta] is negative, shrinks the polygon inward. Returns an array of polygons because inflating/deflating may result in multiple discrete polygons. Returns an empty array if [param delta] is negative and the absolute value of it approximately exceeds the minimum bounding rectangle dimensions of the polygon.
		Each polygon's vertices will be rounded as determined by [param join_type].
		The operation may result in an outer polygon (boundary) and inner polygon (hole) produced which could be distinguished by calling [method is_polygon_clockwise].
		[b]Note:[/b] To translate the polygon's vertices specifically, multiply them to a [Transform2D]:
		[codeblocks]
		[gdscript]
		var polygon = PackedVector2Array([Vector2(0, 0), Vector2(100, 0), Vector2(100, 100), Vector2(0, 100)])
		var offset = Vector2(50, 50)
		polygon = Transform2D(0, offset) * polygon
		print(polygon) # Prints [(50.0, 50.0), (150.0, 50.0), (150.0, 150.0), (50.0, 150.0)]
		[/gdscript]
		[csharp]
		Vector2[] polygon = [new Vector2(0, 0), new Vector2(100, 0), new Vector2(100, 100), new Vector2(0, 100)];
		var offset = new Vector2(50, 50);
		polygon = new Transform2D(0, offset) * polygon;
		GD.Print((Variant)polygon); // Prints [(50, 50), (150, 50), (150, 150), (50, 150)]
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1275354010)
	@:hash_compatibility([3837618924.])
	@:nativeName("offset_polygon")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(2, ":default_value"("Geometry2D.PolyJoinType.JOIN_SQUARE"))
	#if gdscript @:argMeta(2, ":noNullPad"("Geometry2D.PolyJoinType.JOIN_SQUARE")) #end
	public static function offset_polygon(polygon:godot.PackedVector2Array, @:meta("float") delta:Float, @:default_value("Geometry2D.PolyJoinType.JOIN_SQUARE") #if gdscript @:noNullPad("Geometry2D.PolyJoinType.JOIN_SQUARE") #end join_type:godot.Geometry2D_PolyJoinType = godot.Geometry2D_PolyJoinType.JOIN_SQUARE):Array<godot.PackedVector2Array>;
	/**
		Inflates or deflates [param polyline] by [param delta] units (pixels), producing polygons. If [param delta] is positive, makes the polyline grow outward. Returns an array of polygons because inflating/deflating may result in multiple discrete polygons. If [param delta] is negative, returns an empty array.
		Each polygon's vertices will be rounded as determined by [param join_type].
		Each polygon's endpoints will be rounded as determined by [param end_type].
		The operation may result in an outer polygon (boundary) and inner polygon (hole) produced which could be distinguished by calling [method is_polygon_clockwise].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2328231778.)
	@:hash_compatibility([328033063])
	@:nativeName("offset_polyline")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(2, ":default_value"("Geometry2D.PolyJoinType.JOIN_SQUARE"))
	#if gdscript @:argMeta(2, ":noNullPad"("Geometry2D.PolyJoinType.JOIN_SQUARE")) #end
	@:argMeta(3, ":default_value"("Geometry2D.PolyEndType.END_SQUARE"))
	#if gdscript @:argMeta(3, ":noNullPad"("Geometry2D.PolyEndType.END_SQUARE")) #end
	public static function offset_polyline(polyline:godot.PackedVector2Array, @:meta("float") delta:Float, @:default_value("Geometry2D.PolyJoinType.JOIN_SQUARE") #if gdscript @:noNullPad("Geometry2D.PolyJoinType.JOIN_SQUARE") #end join_type:godot.Geometry2D_PolyJoinType = godot.Geometry2D_PolyJoinType.JOIN_SQUARE, @:default_value("Geometry2D.PolyEndType.END_SQUARE") #if gdscript @:noNullPad("Geometry2D.PolyEndType.END_SQUARE") #end end_type:godot.Geometry2D_PolyEndType = godot.Geometry2D_PolyEndType.END_SQUARE):Array<godot.PackedVector2Array>;
	/**
		Given an array of [Vector2]s representing tiles, builds an atlas. The returned dictionary has two keys: [code]points[/code] is a [PackedVector2Array] that specifies the positions of each tile, [code]size[/code] contains the overall size of the whole atlas as [Vector2i].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1337682371)
	@:hash_compatibility(null)
	@:nativeName("make_atlas")
	public static function make_atlas(sizes:godot.PackedVector2Array):godot.Dictionary;
	/**
		Returns the [url=https://en.wikipedia.org/wiki/Bresenham%27s_line_algorithm]Bresenham line[/url] between the [param from] and [param to] points. A Bresenham line is a series of pixels that draws a line and is always 1-pixel thick on every row and column of the drawing (never more, never less).
		Example code to draw a line between two [Marker2D] nodes using a series of [method CanvasItem.draw_rect] calls:
		[codeblock]
		func _draw():
			for pixel in Geometry2D.bresenham_line($MarkerA.position, $MarkerB.position):
				draw_rect(Rect2(pixel, Vector2.ONE), Color.WHITE)
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1989391000)
	@:hash_compatibility(null)
	@:nativeName("bresenham_line")
	public static function bresenham_line(from:godot.Vector2i, to:godot.Vector2i):Array<godot.Vector2i>;
}