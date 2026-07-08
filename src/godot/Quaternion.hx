/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [Quaternion] built-in [Variant] type is a 4D data structure that represents rotation in the form of a [url=https://en.wikipedia.org/wiki/Quaternions_and_spatial_rotation]Hamilton convention quaternion[/url]. Compared to the [Basis] type which can store both rotation and scale, quaternions can [i]only[/i] store rotation.
	A [Quaternion] is composed by 4 floating-point components: [member w], [member x], [member y], and [member z]. These components are very compact in memory, and because of this some operations are more efficient and less likely to cause floating-point errors. Methods such as [method get_angle], [method get_axis], and [method slerp] are faster than their [Basis] counterparts.
	For a great introduction to quaternions, see [url=https://www.youtube.com/watch?v=d4EgbgTm0Bg]this video by 3Blue1Brown[/url]. You do not need to know the math behind quaternions, as Godot provides several helper methods that handle it for you. These include [method slerp] and [method spherical_cubic_interpolate], as well as the [code]*[/code] operator.
	[b]Note:[/b] Quaternions must be normalized before being used for rotation (see [method normalized]).
	[b]Note:[/b] Similarly to [Vector2] and [Vector3], the components of a quaternion use 32-bit precision by default, unlike [float] which is always 64-bit. If double precision is needed, compile the engine with the option [code]precision=double[/code].
	[b]Note:[/b] In a boolean context, a quaternion will evaluate to [code]false[/code] if it's equal to [constant IDENTITY]. Otherwise, a quaternion will always evaluate to [code]true[/code].
**/
@:forward @:forward.new @:forwardStatics @:copyType extern abstract Quaternion(godot.Quaternion_Fields) {
	@:arrayAccess
	public inline function arrayAccessGet(key:Int):Float {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("({0}[{1}])", this, key);
	}
	@:arrayAccess
	public inline function arrayAccessSet(key:Int, value:Float):Float {
		untyped #if gdscript __gdscript__ #else __cpp__ #end("{0}[{1}] = {2}", this, key, value);
		return value;
	}
	@:op(A == B)
	public static inline function eq(self:godot.Quaternion, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	@:op(A != B)
	public static inline function notEq(self:godot.Quaternion, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	/**
		Returns the negative value of the [Quaternion]. This is the same as multiplying all components by [code]-1[/code]. This operation results in a quaternion that represents the same rotation.
	**/
	@:op(-A)
	public static inline function neg(self:godot.Quaternion):godot.Quaternion {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(-{0})", self);
	}
	@:op(!A)
	public static inline function not(self:godot.Quaternion):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(!{0})", self);
	}
	/**
		Multiplies each component of the [Quaternion] by the right [int] value.
		This operation is not meaningful on its own, but it can be used as a part of a larger expression.
	**/
	@:op(A * B)
	public static inline function mult(self:godot.Quaternion, other:Int):godot.Quaternion {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Divides each component of the [Quaternion] by the right [int] value.
		This operation is not meaningful on its own, but it can be used as a part of a larger expression.
	**/
	@:op(A / B)
	public static inline function div(self:godot.Quaternion, other:Int):godot.Quaternion {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) / ({1}))", self, other);
	}
	/**
		Multiplies each component of the [Quaternion] by the right [float] value.
		This operation is not meaningful on its own, but it can be used as a part of a larger expression.
	**/
	@:op(A * B)
	public static inline function mult2(self:godot.Quaternion, other:Float):godot.Quaternion {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Divides each component of the [Quaternion] by the right [float] value.
		This operation is not meaningful on its own, but it can be used as a part of a larger expression.
	**/
	@:op(A / B)
	public static inline function div2(self:godot.Quaternion, other:Float):godot.Quaternion {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) / ({1}))", self, other);
	}
	/**
		Rotates (multiplies) the [param right] vector by this quaternion, returning a [Vector3].
	**/
	@:op(A * B)
	public static inline function mult3(self:godot.Quaternion, other:godot.Vector3):godot.Vector3 {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if the components of both quaternions are exactly equal.
		[b]Note:[/b] Due to floating-point precision errors, consider using [method is_equal_approx] instead, which is more reliable.
	**/
	@:op(A == B)
	public static inline function eq2(self:godot.Quaternion, other:godot.Quaternion):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if the components of both quaternions are not exactly equal.
		[b]Note:[/b] Due to floating-point precision errors, consider using [method is_equal_approx] instead, which is more reliable.
	**/
	@:op(A != B)
	public static inline function notEq2(self:godot.Quaternion, other:godot.Quaternion):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	/**
		Adds each component of the left [Quaternion] to the right [Quaternion].
		This operation is not meaningful on its own, but it can be used as a part of a larger expression, such as approximating an intermediate rotation between two nearby rotations.
	**/
	@:op(A + B)
	public static inline function add(self:godot.Quaternion, other:godot.Quaternion):godot.Quaternion {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) + ({1}))", self, other);
	}
	/**
		Subtracts each component of the left [Quaternion] by the right [Quaternion].
		This operation is not meaningful on its own, but it can be used as a part of a larger expression.
	**/
	@:op(A - B)
	public static inline function sub(self:godot.Quaternion, other:godot.Quaternion):godot.Quaternion {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) - ({1}))", self, other);
	}
	/**
		Composes (multiplies) two quaternions. This rotates the [param right] quaternion (the child) by this quaternion (the parent).
	**/
	@:op(A * B)
	public static inline function mult4(self:godot.Quaternion, other:godot.Quaternion):godot.Quaternion {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp(self:godot.Quaternion, other:godot.Dictionary):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp2(self:godot.Quaternion, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
}