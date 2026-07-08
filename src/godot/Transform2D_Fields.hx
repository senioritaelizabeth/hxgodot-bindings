/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:generated_godot_api @:bindings_api_type("builtin_classes") @:indexing_return_type("Vector2") @:is_keyed(false) @:has_destructor(false) @:copyType @:noCompletion @:avoid_temporaries @:nativeName("Transform2D") extern class Transform2D_Fields {
	/**
		Constructs a [Transform2D] identical to [constant IDENTITY].
		[b]Note:[/b] In C#, this constructs a [Transform2D] with all of its components set to [constant Vector2.ZERO].
	**/
	@:overload(function(from:godot.Transform2D):Void { })
	@:overload(function(rotation:Float, position:godot.Vector2):Void { })
	@:overload(function(rotation:Float, scale:godot.Vector2, skew:Float, position:godot.Vector2):Void { })
	@:overload(function(x_axis:godot.Vector2, y_axis:godot.Vector2, origin:godot.Vector2):Void { })
	@:overload(function(xx:Float, xy:Float, yx:Float, yy:Float, originx:Float, originy:Float):Void { })
	public function new();
	/**
		The transform basis's X axis, and the column [code]0[/code] of the matrix. Combined with [member y], this represents the transform's rotation, scale, and skew.
		On the identity transform, this vector points right ([constant Vector2.RIGHT]).
	**/
	public var x : godot.Vector2;
	/**
		The transform basis's Y axis, and the column [code]1[/code] of the matrix. Combined with [member x], this represents the transform's rotation, scale, and skew.
		On the identity transform, this vector points down ([constant Vector2.DOWN]).
	**/
	public var y : godot.Vector2;
	/**
		The translation offset of this transform, and the column [code]2[/code] of the matrix. In 2D space, this can be seen as the position.
	**/
	public var origin : godot.Vector2;
#if gdscript
	/**
		The identity [Transform2D]. This is a transform with no translation, no rotation, and a scale of [constant Vector2.ONE]. This also means that:
		- The [member x] points right ([constant Vector2.RIGHT]);
		- The [member y] points down ([constant Vector2.DOWN]).
		[codeblock]
		var transform = Transform2D.IDENTITY
		print("| X | Y | Origin")
		print("| %.f | %.f | %.f" % [transform.x.x, transform.y.x, transform.origin.x])
		print("| %.f | %.f | %.f" % [transform.x.y, transform.y.y, transform.origin.y])
		# Prints:
		# | X | Y | Origin
		# | 1 | 0 | 0
		# | 0 | 1 | 0
		[/codeblock]
		If a [Vector2], a [Rect2], a [PackedVector2Array], or another [Transform2D] is transformed (multiplied) by this constant, no transformation occurs.
		[b]Note:[/b] In GDScript, this constant is equivalent to creating a [constructor Transform2D] without any arguments. It can be used to make your code clearer, and for consistency with C#.
	**/
	@:value("Transform2D(1, 0, 0, 1, 0, 0)")
	public static var IDENTITY : godot.Transform2D;
#else
	/**
		The identity [Transform2D]. This is a transform with no translation, no rotation, and a scale of [constant Vector2.ONE]. This also means that:
		- The [member x] points right ([constant Vector2.RIGHT]);
		- The [member y] points down ([constant Vector2.DOWN]).
		[codeblock]
		var transform = Transform2D.IDENTITY
		print("| X | Y | Origin")
		print("| %.f | %.f | %.f" % [transform.x.x, transform.y.x, transform.origin.x])
		print("| %.f | %.f | %.f" % [transform.x.y, transform.y.y, transform.origin.y])
		# Prints:
		# | X | Y | Origin
		# | 1 | 0 | 0
		# | 0 | 1 | 0
		[/codeblock]
		If a [Vector2], a [Rect2], a [PackedVector2Array], or another [Transform2D] is transformed (multiplied) by this constant, no transformation occurs.
		[b]Note:[/b] In GDScript, this constant is equivalent to creating a [constructor Transform2D] without any arguments. It can be used to make your code clearer, and for consistency with C#.
	**/
	@:value("Transform2D(1, 0, 0, 1, 0, 0)")
	public static var IDENTITY(get, never) : godot.Transform2D;

	public static extern inline function get_IDENTITY() return new Transform2D(1, 0, 0, 1, 0, 0);
#end
#if gdscript
	/**
		When any transform is multiplied by [constant FLIP_X], it negates all components of the [member x] axis (the X column).
		When [constant FLIP_X] is multiplied by any transform, it negates the [member Vector2.x] component of all axes (the X row).
	**/
	@:value("Transform2D(-1, 0, 0, 1, 0, 0)")
	public static var FLIP_X : godot.Transform2D;
#else
	/**
		When any transform is multiplied by [constant FLIP_X], it negates all components of the [member x] axis (the X column).
		When [constant FLIP_X] is multiplied by any transform, it negates the [member Vector2.x] component of all axes (the X row).
	**/
	@:value("Transform2D(-1, 0, 0, 1, 0, 0)")
	public static var FLIP_X(get, never) : godot.Transform2D;

	public static extern inline function get_FLIP_X() return new Transform2D(-1, 0, 0, 1, 0, 0);
#end
#if gdscript
	/**
		When any transform is multiplied by [constant FLIP_Y], it negates all components of the [member y] axis (the Y column).
		When [constant FLIP_Y] is multiplied by any transform, it negates the [member Vector2.y] component of all axes (the Y row).
	**/
	@:value("Transform2D(1, 0, 0, -1, 0, 0)")
	public static var FLIP_Y : godot.Transform2D;
#else
	/**
		When any transform is multiplied by [constant FLIP_Y], it negates all components of the [member y] axis (the Y column).
		When [constant FLIP_Y] is multiplied by any transform, it negates the [member Vector2.y] component of all axes (the Y row).
	**/
	@:value("Transform2D(1, 0, 0, -1, 0, 0)")
	public static var FLIP_Y(get, never) : godot.Transform2D;

	public static extern inline function get_FLIP_Y() return new Transform2D(1, 0, 0, -1, 0, 0);
#end
	/**
		Returns the [url=https://en.wikipedia.org/wiki/Invertible_matrix]inverted version of this transform[/url].
		[b]Note:[/b] For this method to return correctly, the transform's basis needs to be [i]orthonormal[/i] (see [method orthonormalized]). That means the basis should only represent a rotation. If it does not, use [method affine_inverse] instead.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1420440541)
	@:nativeName("inverse")
	public function inverse():godot.Transform2D;
	/**
		Returns the inverted version of this transform. Unlike [method inverse], this method works with almost any basis, including non-uniform ones, but is slower.
		[b]Note:[/b] For this method to return correctly, the transform's basis needs to have a determinant that is not exactly [code]0.0[/code] (see [method determinant]).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1420440541)
	@:nativeName("affine_inverse")
	public function affine_inverse():godot.Transform2D;
	/**
		Returns this transform's rotation (in radians). This is equivalent to [member x]'s angle (see [method Vector2.angle]).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("get_rotation")
	public function get_rotation():Float;
	/**
		Returns this transform's translation. Equivalent to [member origin].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2428350749.)
	@:nativeName("get_origin")
	public function get_origin():godot.Vector2;
	/**
		Returns the length of both [member x] and [member y], as a [Vector2]. If this transform's basis is not skewed, this value is the scaling factor. It is not affected by rotation.
		[codeblocks]
		[gdscript]
		var my_transform = Transform2D(
		    Vector2(2, 0),
		    Vector2(0, 4),
		    Vector2(0, 0)
		)
		# Rotating the Transform2D in any way preserves its scale.
		my_transform = my_transform.rotated(TAU / 2)
		
		print(my_transform.get_scale()) # Prints (2.0, 4.0)
		[/gdscript]
		[csharp]
		var myTransform = new Transform2D(
		    Vector3(2.0f, 0.0f),
		    Vector3(0.0f, 4.0f),
		    Vector3(0.0f, 0.0f)
		);
		// Rotating the Transform2D in any way preserves its scale.
		myTransform = myTransform.Rotated(Mathf.Tau / 2.0f);
		
		GD.Print(myTransform.GetScale()); // Prints (2, 4)
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] If the value returned by [method determinant] is negative, the scale is also negative.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2428350749.)
	@:nativeName("get_scale")
	public function get_scale():godot.Vector2;
	/**
		Returns this transform's skew (in radians).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("get_skew")
	public function get_skew():Float;
	/**
		Returns a copy of this transform with its basis orthonormalized. An orthonormal basis is both [i]orthogonal[/i] (the axes are perpendicular to each other) and [i]normalized[/i] (the axes have a length of [code]1.0[/code]), which also means it can only represent a rotation.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1420440541)
	@:nativeName("orthonormalized")
	public function orthonormalized():godot.Transform2D;
	/**
		Returns a copy of this transform rotated by the given [param angle] (in radians).
		If [param angle] is positive, the transform is rotated clockwise.
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding rotation transform [code]R[/code] from the left, i.e., [code]R * X[/code].
		This can be seen as transforming with respect to the global/parent frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(729597514)
	@:nativeName("rotated")
	public function rotated(@:default_value(null) angle:Float):godot.Transform2D;
	/**
		Returns a copy of the transform rotated by the given [param angle] (in radians).
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding rotation transform [code]R[/code] from the right, i.e., [code]X * R[/code].
		This can be seen as transforming with respect to the local frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(729597514)
	@:nativeName("rotated_local")
	public function rotated_local(@:default_value(null) angle:Float):godot.Transform2D;
	/**
		Returns a copy of the transform scaled by the given [param scale] factor.
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding scaling transform [code]S[/code] from the left, i.e., [code]S * X[/code].
		This can be seen as transforming with respect to the global/parent frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1446323263)
	@:nativeName("scaled")
	public function scaled(@:default_value(null) scale:godot.Vector2):godot.Transform2D;
	/**
		Returns a copy of the transform scaled by the given [param scale] factor.
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding scaling transform [code]S[/code] from the right, i.e., [code]X * S[/code].
		This can be seen as transforming with respect to the local frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1446323263)
	@:nativeName("scaled_local")
	public function scaled_local(@:default_value(null) scale:godot.Vector2):godot.Transform2D;
	/**
		Returns a copy of the transform translated by the given [param offset].
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding translation transform [code]T[/code] from the left, i.e., [code]T * X[/code].
		This can be seen as transforming with respect to the global/parent frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1446323263)
	@:nativeName("translated")
	public function translated(@:default_value(null) offset:godot.Vector2):godot.Transform2D;
	/**
		Returns a copy of the transform translated by the given [param offset].
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding translation transform [code]T[/code] from the right, i.e., [code]X * T[/code].
		This can be seen as transforming with respect to the local frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1446323263)
	@:nativeName("translated_local")
	public function translated_local(@:default_value(null) offset:godot.Vector2):godot.Transform2D;
	/**
		Returns the [url=https://en.wikipedia.org/wiki/Determinant]determinant[/url] of this transform basis's matrix. For advanced math, this number can be used to determine a few attributes:
		- If the determinant is exactly [code]0.0[/code], the basis is not invertible (see [method inverse]).
		- If the determinant is a negative number, the basis represents a negative scale.
		[b]Note:[/b] If the basis's scale is the same for every axis, its determinant is always that scale by the power of 2.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("determinant")
	public function determinant():Float;
	/**
		Returns a copy of the [param v] vector, transformed (multiplied) by the transform basis's matrix. Unlike the multiplication operator ([code]*[/code]), this method ignores the [member origin].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2026743667)
	@:nativeName("basis_xform")
	public function basis_xform(@:default_value(null) v:godot.Vector2):godot.Vector2;
	/**
		Returns a copy of the [param v] vector, transformed (multiplied) by the inverse transform basis's matrix (see [method inverse]). This method ignores the [member origin].
		[b]Note:[/b] This method assumes that this transform's basis is [i]orthonormal[/i] (see [method orthonormalized]). If the basis is not orthonormal, [code]transform.affine_inverse().basis_xform(vector)[/code] should be used instead (see [method affine_inverse]).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2026743667)
	@:nativeName("basis_xform_inv")
	public function basis_xform_inv(@:default_value(null) v:godot.Vector2):godot.Vector2;
	/**
		Returns the result of the linear interpolation between this transform and [param xform] by the given [param weight].
		The [param weight] should be between [code]0.0[/code] and [code]1.0[/code] (inclusive). Values outside this range are allowed and can be used to perform [i]extrapolation[/i] instead.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(359399686)
	@:nativeName("interpolate_with")
	public function interpolate_with(@:default_value(null) xform:godot.Transform2D, @:default_value(null) weight:Float):godot.Transform2D;
	/**
		Returns [code]true[/code] if this transform's basis is conformal. A conformal basis is both [i]orthogonal[/i] (the axes are perpendicular to each other) and [i]uniform[/i] (the axes share the same length). This method can be especially useful during physics calculations.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_conformal")
	public function is_conformal():Bool;
	/**
		Returns [code]true[/code] if this transform and [param xform] are approximately equal, by running [method @GlobalScope.is_equal_approx] on each component.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3837431929.)
	@:nativeName("is_equal_approx")
	public function is_equal_approx(@:default_value(null) xform:godot.Transform2D):Bool;
	/**
		Returns [code]true[/code] if this transform is finite, by calling [method @GlobalScope.is_finite] on each component.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_finite")
	public function is_finite():Bool;
	/**
		Returns a copy of the transform rotated such that the rotated X-axis points towards the [param target] position, in global space.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1446323263)
	@:nativeName("looking_at")
	public function looking_at(@:default_value("Vector2(0, 0)") ?target:godot.Vector2):godot.Transform2D;
}