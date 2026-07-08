/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [Transform2D] built-in [Variant] type is a 2×3 [url=https://en.wikipedia.org/wiki/Matrix_(mathematics)]matrix[/url] representing a transformation in 2D space. It contains three [Vector2] values: [member x], [member y], and [member origin]. Together, they can represent translation, rotation, scale, and skew.
	The [member x] and [member y] axes form a 2×2 matrix, known as the transform's [b]basis[/b]. The length of each axis ([method Vector2.length]) influences the transform's scale, while the direction of all axes influence the rotation. Usually, both axes are perpendicular to one another. However, when you rotate one axis individually, the transform becomes skewed. Applying a skewed transform to a 2D sprite will make the sprite appear distorted.
	For a general introduction, see the [url=$DOCS_URL/tutorials/math/matrices_and_transforms.html]Matrices and transforms[/url] tutorial.
	[b]Note:[/b] Unlike [Transform3D], there is no 2D equivalent to the [Basis] type. All mentions of "basis" refer to the [member x] and [member y] components of [Transform2D].
	[b]Note:[/b] In a boolean context, a Transform2D will evaluate to [code]false[/code] if it's equal to [constant IDENTITY]. Otherwise, a Transform2D will always evaluate to [code]true[/code].
**/
@:forward @:forward.new @:forwardStatics @:copyType extern abstract Transform2D(godot.Transform2D_Fields) {
	@:arrayAccess
	public inline function arrayAccessGet(key:Int):godot.Vector2 {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("({0}[{1}])", this, key);
	}
	@:arrayAccess
	public inline function arrayAccessSet(key:Int, value:godot.Vector2):godot.Vector2 {
		untyped #if gdscript __gdscript__ #else __cpp__ #end("{0}[{1}] = {2}", this, key, value);
		return value;
	}
	@:op(A == B)
	public static inline function eq(self:godot.Transform2D, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	@:op(A != B)
	public static inline function notEq(self:godot.Transform2D, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	@:op(!A)
	public static inline function not(self:godot.Transform2D):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(!{0})", self);
	}
	/**
		Multiplies all components of the [Transform2D] by the given [int], including the [member origin]. This affects the transform's scale uniformly.
	**/
	@:op(A * B)
	public static inline function mult(self:godot.Transform2D, other:Int):godot.Transform2D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Divides all components of the [Transform2D] by the given [int], including the [member origin]. This affects the transform's scale uniformly.
	**/
	@:op(A / B)
	public static inline function div(self:godot.Transform2D, other:Int):godot.Transform2D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) / ({1}))", self, other);
	}
	/**
		Multiplies all components of the [Transform2D] by the given [float], including the [member origin]. This affects the transform's scale uniformly.
	**/
	@:op(A * B)
	public static inline function mult2(self:godot.Transform2D, other:Float):godot.Transform2D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Divides all components of the [Transform2D] by the given [float], including the [member origin]. This affects the transform's scale uniformly.
	**/
	@:op(A / B)
	public static inline function div2(self:godot.Transform2D, other:Float):godot.Transform2D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) / ({1}))", self, other);
	}
	/**
		Transforms (multiplies) the [Vector2] by this transformation matrix.
	**/
	@:op(A * B)
	public static inline function mult3(self:godot.Transform2D, other:godot.Vector2):godot.Vector2 {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Transforms (multiplies) the [Rect2] by this transformation matrix.
	**/
	@:op(A * B)
	public static inline function mult4(self:godot.Transform2D, other:godot.Rect2):godot.Rect2 {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if the components of both transforms are exactly equal.
		[b]Note:[/b] Due to floating-point precision errors, consider using [method is_equal_approx] instead, which is more reliable.
	**/
	@:op(A == B)
	public static inline function eq2(self:godot.Transform2D, other:godot.Transform2D):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if the components of both transforms are not equal.
		[b]Note:[/b] Due to floating-point precision errors, consider using [method is_equal_approx] instead, which is more reliable.
	**/
	@:op(A != B)
	public static inline function notEq2(self:godot.Transform2D, other:godot.Transform2D):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	/**
		Transforms (multiplies) this transform by the [param right] transform.
		This is the operation performed between parent and child [CanvasItem] nodes.
		[b]Note:[/b] If you need to only modify one attribute of this transform, consider using one of the following methods, instead:
		- For translation, see [method translated] or [method translated_local].
		- For rotation, see [method rotated] or [method rotated_local].
		- For scale, see [method scaled] or [method scaled_local].
	**/
	@:op(A * B)
	public static inline function mult5(self:godot.Transform2D, other:godot.Transform2D):godot.Transform2D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp(self:godot.Transform2D, other:godot.Dictionary):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp2(self:godot.Transform2D, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	/**
		Transforms (multiplies) every [Vector2] element of the given [PackedVector2Array] by this transformation matrix.
		On larger arrays, this operation is much faster than transforming each [Vector2] individually.
	**/
	@:op(A * B)
	public static inline function mult6(self:godot.Transform2D, other:godot.PackedVector2Array):godot.PackedVector2Array {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
}