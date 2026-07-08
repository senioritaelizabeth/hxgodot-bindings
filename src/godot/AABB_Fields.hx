/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:generated_godot_api @:bindings_api_type("builtin_classes") @:indexing_return_type(null) @:is_keyed(false) @:has_destructor(false) @:copyType @:noCompletion @:avoid_temporaries @:nativeName("AABB") extern class AABB_Fields {
	/**
		Constructs an [AABB] with its [member position] and [member size] set to [constant Vector3.ZERO].
	**/
	@:overload(function(from:godot.AABB):Void { })
	@:overload(function(position:godot.Vector3, size:godot.Vector3):Void { })
	public function new();
	/**
		The origin point. This is usually the corner on the bottom-left and forward of the bounding box.
	**/
	public var position : godot.Vector3;
	/**
		The bounding box's width, height, and depth starting from [member position]. Setting this value also affects the [member end] point.
		[b]Note:[/b] It's recommended setting the width, height, and depth to non-negative values. This is because most methods in Godot assume that the [member position] is the bottom-left-forward corner, and the [member end] is the top-right-back corner. To get an equivalent bounding box with non-negative size, use [method abs].
	**/
	public var size : godot.Vector3;
	/**
		The ending point. This is usually the corner on the top-right and back of the bounding box, and is equivalent to [code]position + size[/code]. Setting this point affects the [member size].
	**/
	public var end : godot.Vector3;
	/**
		Returns an [AABB] equivalent to this bounding box, with its width, height, and depth modified to be non-negative values.
		[codeblocks]
		[gdscript]
		var box = AABB(Vector3(5, 0, 5), Vector3(-20, -10, -5))
		var absolute = box.abs()
		print(absolute.position) # Prints (-15.0, -10.0, 0.0)
		print(absolute.size)     # Prints (20.0, 10.0, 5.0)
		[/gdscript]
		[csharp]
		var box = new Aabb(new Vector3(5, 0, 5), new Vector3(-20, -10, -5));
		var absolute = box.Abs();
		GD.Print(absolute.Position); // Prints (-15, -10, 0)
		GD.Print(absolute.Size);     // Prints (20, 10, 5)
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] It's recommended to use this method when [member size] is negative, as most other methods in Godot assume that the [member size]'s components are greater than [code]0[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1576868580)
	@:nativeName("abs")
	public function abs():godot.AABB;
	/**
		Returns the center point of the bounding box. This is the same as [code]position + (size / 2.0)[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1776574132)
	@:nativeName("get_center")
	public function get_center():godot.Vector3;
	/**
		Returns the bounding box's volume. This is equivalent to [code]size.x * size.y * size.z[/code]. See also [method has_volume].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("get_volume")
	public function get_volume():Float;
	/**
		Returns [code]true[/code] if this bounding box's width, height, and depth are all positive. See also [method get_volume].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("has_volume")
	public function has_volume():Bool;
	/**
		Returns [code]true[/code] if this bounding box has a surface or a length, that is, at least one component of [member size] is greater than [code]0[/code]. Otherwise, returns [code]false[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("has_surface")
	public function has_surface():Bool;
	/**
		Returns [code]true[/code] if the bounding box contains the given [param point]. By convention, points exactly on the right, top, and front sides are [b]not[/b] included.
		[b]Note:[/b] This method is not reliable for [AABB] with a [i]negative[/i] [member size]. Use [method abs] first to get a valid bounding box.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1749054343)
	@:nativeName("has_point")
	public function has_point(@:default_value(null) point:godot.Vector3):Bool;
	/**
		Returns [code]true[/code] if this bounding box and [param aabb] are approximately equal, by calling [method Vector3.is_equal_approx] on the [member position] and the [member size].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(299946684)
	@:nativeName("is_equal_approx")
	public function is_equal_approx(@:default_value(null) aabb:godot.AABB):Bool;
	/**
		Returns [code]true[/code] if this bounding box's values are finite, by calling [method Vector3.is_finite] on the [member position] and the [member size].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_finite")
	public function is_finite():Bool;
	/**
		Returns [code]true[/code] if this bounding box overlaps with the box [param with]. The edges of both boxes are [i]always[/i] excluded.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(299946684)
	@:nativeName("intersects")
	public function intersects(@:default_value(null) with:godot.AABB):Bool;
	/**
		Returns [code]true[/code] if this bounding box [i]completely[/i] encloses the [param with] box. The edges of both boxes are included.
		[codeblocks]
		[gdscript]
		var a = AABB(Vector3(0, 0, 0), Vector3(4, 4, 4))
		var b = AABB(Vector3(1, 1, 1), Vector3(3, 3, 3))
		var c = AABB(Vector3(2, 2, 2), Vector3(8, 8, 8))
		
		print(a.encloses(a)) # Prints true
		print(a.encloses(b)) # Prints true
		print(a.encloses(c)) # Prints false
		[/gdscript]
		[csharp]
		var a = new Aabb(new Vector3(0, 0, 0), new Vector3(4, 4, 4));
		var b = new Aabb(new Vector3(1, 1, 1), new Vector3(3, 3, 3));
		var c = new Aabb(new Vector3(2, 2, 2), new Vector3(8, 8, 8));
		
		GD.Print(a.Encloses(a)); // Prints True
		GD.Print(a.Encloses(b)); // Prints True
		GD.Print(a.Encloses(c)); // Prints False
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(299946684)
	@:nativeName("encloses")
	public function encloses(@:default_value(null) with:godot.AABB):Bool;
	/**
		Returns [code]true[/code] if this bounding box is on both sides of the given [param plane].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1150170233)
	@:nativeName("intersects_plane")
	public function intersects_plane(@:default_value(null) plane:godot.Plane):Bool;
	/**
		Returns the intersection between this bounding box and [param with]. If the boxes do not intersect, returns an empty [AABB]. If the boxes intersect at the edge, returns a flat [AABB] with no volume (see [method has_surface] and [method has_volume]).
		[codeblocks]
		[gdscript]
		var box1 = AABB(Vector3(0, 0, 0), Vector3(5, 2, 8))
		var box2 = AABB(Vector3(2, 0, 2), Vector3(8, 4, 4))
		
		var intersection = box1.intersection(box2)
		print(intersection.position) # Prints (2.0, 0.0, 2.0)
		print(intersection.size)     # Prints (3.0, 2.0, 4.0)
		[/gdscript]
		[csharp]
		var box1 = new Aabb(new Vector3(0, 0, 0), new Vector3(5, 2, 8));
		var box2 = new Aabb(new Vector3(2, 0, 2), new Vector3(8, 4, 4));
		
		var intersection = box1.Intersection(box2);
		GD.Print(intersection.Position); // Prints (2, 0, 2)
		GD.Print(intersection.Size);     // Prints (3, 2, 4)
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] If you only need to know whether two bounding boxes are intersecting, use [method intersects], instead.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1271470306)
	@:nativeName("intersection")
	public function intersection(@:default_value(null) with:godot.AABB):godot.AABB;
	/**
		Returns an [AABB] that encloses both this bounding box and [param with] around the edges. See also [method encloses].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1271470306)
	@:nativeName("merge")
	public function merge(@:default_value(null) with:godot.AABB):godot.AABB;
	/**
		Returns a copy of this bounding box expanded to align the edges with the given [param to_point], if necessary.
		[codeblocks]
		[gdscript]
		var box = AABB(Vector3(0, 0, 0), Vector3(5, 2, 5))
		
		box = box.expand(Vector3(10, 0, 0))
		print(box.position) # Prints (0.0, 0.0, 0.0)
		print(box.size)     # Prints (10.0, 2.0, 5.0)
		
		box = box.expand(Vector3(-5, 0, 5))
		print(box.position) # Prints (-5.0, 0.0, 0.0)
		print(box.size)     # Prints (15.0, 2.0, 5.0)
		[/gdscript]
		[csharp]
		var box = new Aabb(new Vector3(0, 0, 0), new Vector3(5, 2, 5));
		
		box = box.Expand(new Vector3(10, 0, 0));
		GD.Print(box.Position); // Prints (0, 0, 0)
		GD.Print(box.Size);     // Prints (10, 2, 5)
		
		box = box.Expand(new Vector3(-5, 0, 5));
		GD.Print(box.Position); // Prints (-5, 0, 0)
		GD.Print(box.Size);     // Prints (15, 2, 5)
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2851643018.)
	@:nativeName("expand")
	public function expand(@:default_value(null) to_point:godot.Vector3):godot.AABB;
	/**
		Returns a copy of this bounding box extended on all sides by the given amount [param by]. A negative amount shrinks the box instead.
		[codeblocks]
		[gdscript]
		var a = AABB(Vector3(4, 4, 4), Vector3(8, 8, 8)).grow(4)
		print(a.position) # Prints (0.0, 0.0, 0.0)
		print(a.size)     # Prints (16.0, 16.0, 16.0)
		
		var b = AABB(Vector3(0, 0, 0), Vector3(8, 4, 2)).grow(2)
		print(b.position) # Prints (-2.0, -2.0, -2.0)
		print(b.size)     # Prints (12.0, 8.0, 6.0)
		[/gdscript]
		[csharp]
		var a = new Aabb(new Vector3(4, 4, 4), new Vector3(8, 8, 8)).Grow(4);
		GD.Print(a.Position); // Prints (0, 0, 0)
		GD.Print(a.Size);     // Prints (16, 16, 16)
		
		var b = new Aabb(new Vector3(0, 0, 0), new Vector3(8, 4, 2)).Grow(2);
		GD.Print(b.Position); // Prints (-2, -2, -2)
		GD.Print(b.Size);     // Prints (12, 8, 6)
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(239217291)
	@:nativeName("grow")
	public function grow(@:default_value(null) by:Float):godot.AABB;
	/**
		Returns the vertex's position of this bounding box that's the farthest in the given direction. This point is commonly known as the support point in collision detection algorithms.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2923479887.)
	@:nativeName("get_support")
	public function get_support(@:default_value(null) direction:godot.Vector3):godot.Vector3;
	/**
		Returns the longest normalized axis of this bounding box's [member size], as a [Vector3] ([constant Vector3.RIGHT], [constant Vector3.UP], or [constant Vector3.BACK]).
		[codeblocks]
		[gdscript]
		var box = AABB(Vector3(0, 0, 0), Vector3(2, 4, 8))
		
		print(box.get_longest_axis())       # Prints (0.0, 0.0, 1.0)
		print(box.get_longest_axis_index()) # Prints 2
		print(box.get_longest_axis_size())  # Prints 8.0
		[/gdscript]
		[csharp]
		var box = new Aabb(new Vector3(0, 0, 0), new Vector3(2, 4, 8));
		
		GD.Print(box.GetLongestAxis());      // Prints (0, 0, 1)
		GD.Print(box.GetLongestAxisIndex()); // Prints Z
		GD.Print(box.GetLongestAxisSize());  // Prints 8
		[/csharp]
		[/codeblocks]
		See also [method get_longest_axis_index] and [method get_longest_axis_size].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1776574132)
	@:nativeName("get_longest_axis")
	public function get_longest_axis():godot.Vector3;
	/**
		Returns the index to the longest axis of this bounding box's [member size] (see [constant Vector3.AXIS_X], [constant Vector3.AXIS_Y], and [constant Vector3.AXIS_Z]).
		For an example, see [method get_longest_axis].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("get_longest_axis_index")
	public function get_longest_axis_index():Int;
	/**
		Returns the longest dimension of this bounding box's [member size].
		For an example, see [method get_longest_axis].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("get_longest_axis_size")
	public function get_longest_axis_size():Float;
	/**
		Returns the shortest normalized axis of this bounding box's [member size], as a [Vector3] ([constant Vector3.RIGHT], [constant Vector3.UP], or [constant Vector3.BACK]).
		[codeblocks]
		[gdscript]
		var box = AABB(Vector3(0, 0, 0), Vector3(2, 4, 8))
		
		print(box.get_shortest_axis())       # Prints (1.0, 0.0, 0.0)
		print(box.get_shortest_axis_index()) # Prints 0
		print(box.get_shortest_axis_size())  # Prints 2.0
		[/gdscript]
		[csharp]
		var box = new Aabb(new Vector3(0, 0, 0), new Vector3(2, 4, 8));
		
		GD.Print(box.GetShortestAxis());      // Prints (1, 0, 0)
		GD.Print(box.GetShortestAxisIndex()); // Prints X
		GD.Print(box.GetShortestAxisSize());  // Prints 2
		[/csharp]
		[/codeblocks]
		See also [method get_shortest_axis_index] and [method get_shortest_axis_size].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1776574132)
	@:nativeName("get_shortest_axis")
	public function get_shortest_axis():godot.Vector3;
	/**
		Returns the index to the shortest axis of this bounding box's [member size] (see [constant Vector3.AXIS_X], [constant Vector3.AXIS_Y], and [constant Vector3.AXIS_Z]).
		For an example, see [method get_shortest_axis].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("get_shortest_axis_index")
	public function get_shortest_axis_index():Int;
	/**
		Returns the shortest dimension of this bounding box's [member size].
		For an example, see [method get_shortest_axis].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("get_shortest_axis_size")
	public function get_shortest_axis_size():Float;
	/**
		Returns the position of one of the 8 vertices that compose this bounding box. With an [param idx] of [code]0[/code] this is the same as [member position], and an [param idx] of [code]7[/code] is the same as [member end].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1394941017)
	@:nativeName("get_endpoint")
	public function get_endpoint(@:default_value(null) idx:Int):godot.Vector3;
	/**
		Returns the first point where this bounding box and the given segment intersect, as a [Vector3]. If no intersection occurs, returns [code]null[/code].
		The segment begins at [param from] and ends at [param to].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2048133369)
	@:nativeName("intersects_segment")
	public function intersects_segment(@:default_value(null) from:godot.Vector3, @:default_value(null) to:godot.Vector3):Dynamic;
	/**
		Returns the first point where this bounding box and the given ray intersect, as a [Vector3]. If no intersection occurs, returns [code]null[/code].
		The ray begin at [param from], faces [param dir] and extends towards infinity.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2048133369)
	@:nativeName("intersects_ray")
	public function intersects_ray(@:default_value(null) from:godot.Vector3, @:default_value(null) dir:godot.Vector3):Dynamic;
}