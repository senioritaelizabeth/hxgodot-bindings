/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:generated_godot_api @:bindings_api_type("builtin_classes") @:indexing_return_type(null) @:is_keyed(false) @:has_destructor(false) @:copyType @:noCompletion @:avoid_temporaries @:nativeName("Transform3D") extern class Transform3D_Fields {
	/**
		Constructs a [Transform3D] identical to [constant IDENTITY].
		[b]Note:[/b] In C#, this constructs a [Transform3D] with its [member origin] and the components of its [member basis] set to [constant Vector3.ZERO].
	**/
	@:overload(function(from:godot.Transform3D):Void { })
	@:overload(function(basis:godot.Basis, origin:godot.Vector3):Void { })
	@:overload(function(x_axis:godot.Vector3, y_axis:godot.Vector3, z_axis:godot.Vector3, origin:godot.Vector3):Void { })
	@:overload(function(from:godot.Projection):Void { })
	@:overload(function(basisxx:Float, basisxy:Float, basisxz:Float, basisyx:Float, basisyy:Float, basisyz:Float, basiszx:Float, basiszy:Float, basiszz:Float, originx:Float, originy:Float, originz:Float):Void { })
	public function new();
	/**
		The [Basis] of this transform. It is composed by 3 axes ([member Basis.x], [member Basis.y], and [member Basis.z]). Together, these represent the transform's rotation, scale, and shear.
	**/
	public var basis : godot.Basis;
	/**
		The translation offset of this transform. In 3D space, this can be seen as the position.
	**/
	public var origin : godot.Vector3;
#if gdscript
	/**
		The identity [Transform3D]. This is a transform with no translation, no rotation, and a scale of [constant Vector3.ONE]. Its [member basis] is equal to [constant Basis.IDENTITY]. This also means that:
		- Its [member Basis.x] points right ([constant Vector3.RIGHT]);
		- Its [member Basis.y] points up ([constant Vector3.UP]);
		- Its [member Basis.z] points back ([constant Vector3.BACK]).
		[codeblock]
		var transform = Transform3D.IDENTITY
		var basis = transform.basis
		print("| X | Y | Z | Origin")
		print("| %.f | %.f | %.f | %.f" % [basis.x.x, basis.y.x, basis.z.x, transform.origin.x])
		print("| %.f | %.f | %.f | %.f" % [basis.x.y, basis.y.y, basis.z.y, transform.origin.y])
		print("| %.f | %.f | %.f | %.f" % [basis.x.z, basis.y.z, basis.z.z, transform.origin.z])
		# Prints:
		# | X | Y | Z | Origin
		# | 1 | 0 | 0 | 0
		# | 0 | 1 | 0 | 0
		# | 0 | 0 | 1 | 0
		[/codeblock]
		If a [Vector3], an [AABB], a [Plane], a [PackedVector3Array], or another [Transform3D] is transformed (multiplied) by this constant, no transformation occurs.
		[b]Note:[/b] In GDScript, this constant is equivalent to creating a [constructor Transform3D] without any arguments. It can be used to make your code clearer, and for consistency with C#.
	**/
	@:value("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)")
	public static var IDENTITY : godot.Transform3D;
#else
	/**
		The identity [Transform3D]. This is a transform with no translation, no rotation, and a scale of [constant Vector3.ONE]. Its [member basis] is equal to [constant Basis.IDENTITY]. This also means that:
		- Its [member Basis.x] points right ([constant Vector3.RIGHT]);
		- Its [member Basis.y] points up ([constant Vector3.UP]);
		- Its [member Basis.z] points back ([constant Vector3.BACK]).
		[codeblock]
		var transform = Transform3D.IDENTITY
		var basis = transform.basis
		print("| X | Y | Z | Origin")
		print("| %.f | %.f | %.f | %.f" % [basis.x.x, basis.y.x, basis.z.x, transform.origin.x])
		print("| %.f | %.f | %.f | %.f" % [basis.x.y, basis.y.y, basis.z.y, transform.origin.y])
		print("| %.f | %.f | %.f | %.f" % [basis.x.z, basis.y.z, basis.z.z, transform.origin.z])
		# Prints:
		# | X | Y | Z | Origin
		# | 1 | 0 | 0 | 0
		# | 0 | 1 | 0 | 0
		# | 0 | 0 | 1 | 0
		[/codeblock]
		If a [Vector3], an [AABB], a [Plane], a [PackedVector3Array], or another [Transform3D] is transformed (multiplied) by this constant, no transformation occurs.
		[b]Note:[/b] In GDScript, this constant is equivalent to creating a [constructor Transform3D] without any arguments. It can be used to make your code clearer, and for consistency with C#.
	**/
	@:value("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)")
	public static var IDENTITY(get, never) : godot.Transform3D;

	public static extern inline function get_IDENTITY() return new Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0);
#end
#if gdscript
	/**
		[Transform3D] with mirroring applied perpendicular to the YZ plane. Its [member basis] is equal to [constant Basis.FLIP_X].
	**/
	@:value("Transform3D(-1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)")
	public static var FLIP_X : godot.Transform3D;
#else
	/**
		[Transform3D] with mirroring applied perpendicular to the YZ plane. Its [member basis] is equal to [constant Basis.FLIP_X].
	**/
	@:value("Transform3D(-1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)")
	public static var FLIP_X(get, never) : godot.Transform3D;

	public static extern inline function get_FLIP_X() return new Transform3D(-1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0);
#end
#if gdscript
	/**
		[Transform3D] with mirroring applied perpendicular to the XZ plane. Its [member basis] is equal to [constant Basis.FLIP_Y].
	**/
	@:value("Transform3D(1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0)")
	public static var FLIP_Y : godot.Transform3D;
#else
	/**
		[Transform3D] with mirroring applied perpendicular to the XZ plane. Its [member basis] is equal to [constant Basis.FLIP_Y].
	**/
	@:value("Transform3D(1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0)")
	public static var FLIP_Y(get, never) : godot.Transform3D;

	public static extern inline function get_FLIP_Y() return new Transform3D(1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0);
#end
#if gdscript
	/**
		[Transform3D] with mirroring applied perpendicular to the XY plane. Its [member basis] is equal to [constant Basis.FLIP_Z].
	**/
	@:value("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0)")
	public static var FLIP_Z : godot.Transform3D;
#else
	/**
		[Transform3D] with mirroring applied perpendicular to the XY plane. Its [member basis] is equal to [constant Basis.FLIP_Z].
	**/
	@:value("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0)")
	public static var FLIP_Z(get, never) : godot.Transform3D;

	public static extern inline function get_FLIP_Z() return new Transform3D(1, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0);
#end
	/**
		Returns the [url=https://en.wikipedia.org/wiki/Invertible_matrix]inverted version of this transform[/url]. See also [method Basis.inverse].
		[b]Note:[/b] For this method to return correctly, the transform's [member basis] needs to be [i]orthonormal[/i] (see [method orthonormalized]). That means the basis should only represent a rotation. If it does not, use [method affine_inverse] instead.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3816817146.)
	@:nativeName("inverse")
	public function inverse():godot.Transform3D;
	/**
		Returns the inverted version of this transform. Unlike [method inverse], this method works with almost any [member basis], including non-uniform ones, but is slower. See also [method Basis.inverse].
		[b]Note:[/b] For this method to return correctly, the transform's [member basis] needs to have a determinant that is not exactly [code]0.0[/code] (see [method Basis.determinant]).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3816817146.)
	@:nativeName("affine_inverse")
	public function affine_inverse():godot.Transform3D;
	/**
		Returns a copy of this transform with its [member basis] orthonormalized. An orthonormal basis is both [i]orthogonal[/i] (the axes are perpendicular to each other) and [i]normalized[/i] (the axes have a length of [code]1.0[/code]), which also means it can only represent a rotation. See also [method Basis.orthonormalized].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3816817146.)
	@:nativeName("orthonormalized")
	public function orthonormalized():godot.Transform3D;
	/**
		Returns a copy of this transform rotated around the given [param axis] by the given [param angle] (in radians).
		The [param axis] must be a normalized vector (see [method Vector3.normalized]). If [param angle] is positive, the basis is rotated counter-clockwise around the axis.
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding rotation transform [code]R[/code] from the left, i.e., [code]R * X[/code].
		This can be seen as transforming with respect to the global/parent frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1563203923)
	@:nativeName("rotated")
	public function rotated(@:default_value(null) axis:godot.Vector3, @:default_value(null) angle:Float):godot.Transform3D;
	/**
		Returns a copy of this transform rotated around the given [param axis] by the given [param angle] (in radians).
		The [param axis] must be a normalized vector in the transform's local coordinate system. For example, to rotate around the local X-axis, use [constant Vector3.RIGHT].
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding rotation transform [code]R[/code] from the right, i.e., [code]X * R[/code].
		This can be seen as transforming with respect to the local frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1563203923)
	@:nativeName("rotated_local")
	public function rotated_local(@:default_value(null) axis:godot.Vector3, @:default_value(null) angle:Float):godot.Transform3D;
	/**
		Returns a copy of this transform scaled by the given [param scale] factor.
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding scaling transform [code]S[/code] from the left, i.e., [code]S * X[/code].
		This can be seen as transforming with respect to the global/parent frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1405596198)
	@:nativeName("scaled")
	public function scaled(@:default_value(null) scale:godot.Vector3):godot.Transform3D;
	/**
		Returns a copy of this transform scaled by the given [param scale] factor.
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding scaling transform [code]S[/code] from the right, i.e., [code]X * S[/code].
		This can be seen as transforming with respect to the local frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1405596198)
	@:nativeName("scaled_local")
	public function scaled_local(@:default_value(null) scale:godot.Vector3):godot.Transform3D;
	/**
		Returns a copy of this transform translated by the given [param offset].
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding translation transform [code]T[/code] from the left, i.e., [code]T * X[/code].
		This can be seen as transforming with respect to the global/parent frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1405596198)
	@:nativeName("translated")
	public function translated(@:default_value(null) offset:godot.Vector3):godot.Transform3D;
	/**
		Returns a copy of this transform translated by the given [param offset].
		This method is an optimized version of multiplying the given transform [code]X[/code] with a corresponding translation transform [code]T[/code] from the right, i.e., [code]X * T[/code].
		This can be seen as transforming with respect to the local frame.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1405596198)
	@:nativeName("translated_local")
	public function translated_local(@:default_value(null) offset:godot.Vector3):godot.Transform3D;
	/**
		Returns a copy of this transform rotated so that the forward axis (-Z) points towards the [param target] position.
		The up axis (+Y) points as close to the [param up] vector as possible while staying perpendicular to the forward axis. The resulting transform is orthonormalized. The existing rotation, scale, and skew information from the original transform is discarded. The [param target] and [param up] vectors cannot be zero, cannot be parallel to each other, and are defined in global/parent space.
		If [param use_model_front] is [code]true[/code], the +Z axis (asset front) is treated as forward (implies +X is left) and points toward the [param target] position. By default, the -Z axis (camera forward) is treated as forward (implies +X is right).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(90889270)
	@:nativeName("looking_at")
	public function looking_at(@:default_value(null) target:godot.Vector3, @:default_value("Vector3(0, 1, 0)") ?up:godot.Vector3, @:default_value("false") ?use_model_front:Bool):godot.Transform3D;
	/**
		Returns the result of the linear interpolation between this transform and [param xform] by the given [param weight].
		The [param weight] should be between [code]0.0[/code] and [code]1.0[/code] (inclusive). Values outside this range are allowed and can be used to perform [i]extrapolation[/i] instead.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1786453358)
	@:nativeName("interpolate_with")
	public function interpolate_with(@:default_value(null) xform:godot.Transform3D, @:default_value(null) weight:Float):godot.Transform3D;
	/**
		Returns [code]true[/code] if this transform and [param xform] are approximately equal, by running [method @GlobalScope.is_equal_approx] on each component.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(696001652)
	@:nativeName("is_equal_approx")
	public function is_equal_approx(@:default_value(null) xform:godot.Transform3D):Bool;
	/**
		Returns [code]true[/code] if this transform is finite, by calling [method @GlobalScope.is_finite] on each component.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_finite")
	public function is_finite():Bool;
}