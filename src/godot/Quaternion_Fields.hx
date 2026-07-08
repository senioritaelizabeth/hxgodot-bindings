/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:generated_godot_api @:bindings_api_type("builtin_classes") @:indexing_return_type("float") @:is_keyed(false) @:has_destructor(false) @:copyType @:noCompletion @:avoid_temporaries @:nativeName("Quaternion") extern class Quaternion_Fields {
	/**
		Constructs a [Quaternion] identical to [constant IDENTITY].
		[b]Note:[/b] In C#, this constructs a [Quaternion] with all of its components set to [code]0.0[/code].
	**/
	@:overload(function(from:godot.Quaternion):Void { })
	@:overload(function(from:godot.Basis):Void { })
	@:overload(function(axis:godot.Vector3, angle:Float):Void { })
	@:overload(function(arc_from:godot.Vector3, arc_to:godot.Vector3):Void { })
	@:overload(function(x:Float, y:Float, z:Float, w:Float):Void { })
	public function new();
	/**
		X component of the quaternion. This is the value along the "imaginary" [code]i[/code] axis.
		[b]Note:[/b] Quaternion components should usually not be manipulated directly.
	**/
	public var x : Float;
	/**
		Y component of the quaternion. This is the value along the "imaginary" [code]j[/code] axis.
		[b]Note:[/b] Quaternion components should usually not be manipulated directly.
	**/
	public var y : Float;
	/**
		Z component of the quaternion. This is the value along the "imaginary" [code]k[/code] axis.
		[b]Note:[/b] Quaternion components should usually not be manipulated directly.
	**/
	public var z : Float;
	/**
		W component of the quaternion. This is the "real" part.
		[b]Note:[/b] Quaternion components should usually not be manipulated directly.
	**/
	public var w : Float;
#if gdscript
	/**
		The identity quaternion, representing no rotation. This has the same rotation as [constant Basis.IDENTITY].
		If a [Vector3] is rotated (multiplied) by this quaternion, it does not change.
		[b]Note:[/b] In GDScript, this constant is equivalent to creating a [constructor Quaternion] without any arguments. It can be used to make your code clearer, and for consistency with C#.
	**/
	@:value("Quaternion(0, 0, 0, 1)")
	public static var IDENTITY : godot.Quaternion;
#else
	/**
		The identity quaternion, representing no rotation. This has the same rotation as [constant Basis.IDENTITY].
		If a [Vector3] is rotated (multiplied) by this quaternion, it does not change.
		[b]Note:[/b] In GDScript, this constant is equivalent to creating a [constructor Quaternion] without any arguments. It can be used to make your code clearer, and for consistency with C#.
	**/
	@:value("Quaternion(0, 0, 0, 1)")
	public static var IDENTITY(get, never) : godot.Quaternion;

	public static extern inline function get_IDENTITY() return new Quaternion(0, 0, 0, 1);
#end
	/**
		Returns this quaternion's length, also called magnitude.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("length")
	public function length():Float;
	/**
		Returns this quaternion's length, squared.
		[b]Note:[/b] This method is faster than [method length], so prefer it if you only need to compare quaternion lengths.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("length_squared")
	public function length_squared():Float;
	/**
		Returns a copy of this quaternion, normalized so that its length is [code]1.0[/code]. See also [method is_normalized].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(4274879941.)
	@:nativeName("normalized")
	public function normalized():godot.Quaternion;
	/**
		Returns [code]true[/code] if this quaternion is normalized. See also [method normalized].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_normalized")
	public function is_normalized():Bool;
	/**
		Returns [code]true[/code] if this quaternion and [param to] are approximately equal, by calling [method @GlobalScope.is_equal_approx] on each component.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1682156903)
	@:nativeName("is_equal_approx")
	public function is_equal_approx(@:default_value(null) to:godot.Quaternion):Bool;
	/**
		Returns [code]true[/code] if this quaternion is finite, by calling [method @GlobalScope.is_finite] on each component.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_finite")
	public function is_finite():Bool;
	/**
		Returns the inverse version of this quaternion, inverting the sign of every component except [member w].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(4274879941.)
	@:nativeName("inverse")
	public function inverse():godot.Quaternion;
	/**
		Returns the logarithm of this quaternion. Multiplies this quaternion's rotation axis by its rotation angle, and stores the result in the returned quaternion's vector part ([member x], [member y], and [member z]). The returned quaternion's real part ([member w]) is always [code]0.0[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(4274879941.)
	@:nativeName("log")
	public function log():godot.Quaternion;
	/**
		Returns the exponential of this quaternion. The rotation axis of the result is the normalized rotation axis of this quaternion, the angle of the result is the length of the vector part of this quaternion.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(4274879941.)
	@:nativeName("exp")
	public function exp():godot.Quaternion;
	/**
		Returns the angle between this quaternion and [param to]. This is the magnitude of the angle you would need to rotate by to get from one to the other.
		[b]Note:[/b] The magnitude of the floating-point error for this method is abnormally high, so methods such as [code]is_zero_approx[/code] will not work reliably.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3244682419.)
	@:nativeName("angle_to")
	public function angle_to(@:default_value(null) to:godot.Quaternion):Float;
	/**
		Returns the dot product between this quaternion and [param with].
		This is equivalent to [code](quat.x * with.x) + (quat.y * with.y) + (quat.z * with.z) + (quat.w * with.w)[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3244682419.)
	@:nativeName("dot")
	public function dot(@:default_value(null) with:godot.Quaternion):Float;
	/**
		Performs a spherical-linear interpolation with the [param to] quaternion, given a [param weight] and returns the result. Both this quaternion and [param to] must be normalized.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1773590316)
	@:nativeName("slerp")
	public function slerp(@:default_value(null) to:godot.Quaternion, @:default_value(null) weight:Float):godot.Quaternion;
	/**
		Performs a spherical-linear interpolation with the [param to] quaternion, given a [param weight] and returns the result. Unlike [method slerp], this method does not check if the rotation path is smaller than 90 degrees. Both this quaternion and [param to] must be normalized.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1773590316)
	@:nativeName("slerpni")
	public function slerpni(@:default_value(null) to:godot.Quaternion, @:default_value(null) weight:Float):godot.Quaternion;
	/**
		Performs a spherical cubic interpolation between quaternions [param pre_a], this vector, [param b], and [param post_b], by the given amount [param weight].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2150967576.)
	@:nativeName("spherical_cubic_interpolate")
	public function spherical_cubic_interpolate(@:default_value(null) b:godot.Quaternion, @:default_value(null) pre_a:godot.Quaternion, @:default_value(null) post_b:godot.Quaternion, @:default_value(null) weight:Float):godot.Quaternion;
	/**
		Performs a spherical cubic interpolation between quaternions [param pre_a], this vector, [param b], and [param post_b], by the given amount [param weight].
		It can perform smoother interpolation than [method spherical_cubic_interpolate] by the time values.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1436023539)
	@:nativeName("spherical_cubic_interpolate_in_time")
	public function spherical_cubic_interpolate_in_time(@:default_value(null) b:godot.Quaternion, @:default_value(null) pre_a:godot.Quaternion, @:default_value(null) post_b:godot.Quaternion, @:default_value(null) weight:Float, @:default_value(null) b_t:Float, @:default_value(null) pre_a_t:Float, @:default_value(null) post_b_t:Float):godot.Quaternion;
	/**
		Returns this quaternion's rotation as a [Vector3] of [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians.
		The order of each consecutive rotation can be changed with [param order] (see [enum EulerOrder] constants). In Godot, Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used ([constant EULER_ORDER_YXZ]): since we are decomposing, local Z (roll) is calculated first, then local X (pitch), and lastly local Y (yaw). When using the opposite method [method from_euler] to compose a rotation, this order is reversed.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1394941017)
	@:nativeName("get_euler")
	public function get_euler(@:default_value("2") ?order:Int):godot.Vector3;
	/**
		Constructs a new [Quaternion] from the given [Vector3] of [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians. In Godot, Euler angles always use intrinsic order. This method always uses the intrinsic YXZ convention ([constant EULER_ORDER_YXZ]).
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(true)
	@:hash(4053467903.)
	@:nativeName("from_euler")
	public static function from_euler(@:default_value(null) euler:godot.Vector3):godot.Quaternion;
	/**
		Returns the rotation axis of the rotation represented by this quaternion.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1776574132)
	@:nativeName("get_axis")
	public function get_axis():godot.Vector3;
	/**
		Returns the angle of the rotation represented by this quaternion.
		[b]Note:[/b] The quaternion must be normalized.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("get_angle")
	public function get_angle():Float;
}