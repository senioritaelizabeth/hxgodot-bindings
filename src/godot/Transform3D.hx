/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [Transform3D] built-in [Variant] type is a 3×4 matrix representing a transformation in 3D space. It contains a [Basis], which on its own can represent rotation, scale, and shear. Additionally, combined with its own [member origin], the transform can also represent a translation.
	For a general introduction, see the [url=$DOCS_URL/tutorials/math/matrices_and_transforms.html]Matrices and transforms[/url] tutorial.
	[b]Note:[/b] Godot uses a [url=https://en.wikipedia.org/wiki/Right-hand_rule]right-handed coordinate system[/url], which is a common standard. For directions, the convention for built-in types like [Camera3D] is for -Z to point forward (+X is right, +Y is up, and +Z is back). Other objects may use different direction conventions. For more information, see the [url=$DOCS_URL/tutorials/assets_pipeline/importing_3d_scenes/model_export_considerations.html#d-asset-direction-conventions]3D asset direction conventions[/url] tutorial.
	[b]Note:[/b] In a boolean context, a Transform3D will evaluate to [code]false[/code] if it's equal to [constant IDENTITY]. Otherwise, a Transform3D will always evaluate to [code]true[/code].
**/
@:forward @:forward.new @:forwardStatics @:copyType extern abstract Transform3D(godot.Transform3D_Fields) {
	@:op(A == B)
	public static inline function eq(self:godot.Transform3D, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	@:op(A != B)
	public static inline function notEq(self:godot.Transform3D, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	@:op(!A)
	public static inline function not(self:godot.Transform3D):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(!{0})", self);
	}
	/**
		Multiplies all components of the [Transform3D] by the given [int], including the [member origin]. This affects the transform's scale uniformly, scaling the [member basis].
	**/
	@:op(A * B)
	public static inline function mult(self:godot.Transform3D, other:Int):godot.Transform3D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Divides all components of the [Transform3D] by the given [int], including the [member origin]. This affects the transform's scale uniformly, scaling the [member basis].
	**/
	@:op(A / B)
	public static inline function div(self:godot.Transform3D, other:Int):godot.Transform3D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) / ({1}))", self, other);
	}
	/**
		Multiplies all components of the [Transform3D] by the given [float], including the [member origin]. This affects the transform's scale uniformly, scaling the [member basis].
	**/
	@:op(A * B)
	public static inline function mult2(self:godot.Transform3D, other:Float):godot.Transform3D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Divides all components of the [Transform3D] by the given [float], including the [member origin]. This affects the transform's scale uniformly, scaling the [member basis].
	**/
	@:op(A / B)
	public static inline function div2(self:godot.Transform3D, other:Float):godot.Transform3D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) / ({1}))", self, other);
	}
	/**
		Transforms (multiplies) the [Vector3] by this transformation matrix.
	**/
	@:op(A * B)
	public static inline function mult3(self:godot.Transform3D, other:godot.Vector3):godot.Vector3 {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Transforms (multiplies) the [Plane] by this transformation matrix.
	**/
	@:op(A * B)
	public static inline function mult4(self:godot.Transform3D, other:godot.Plane):godot.Plane {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Transforms (multiplies) the [AABB] by this transformation matrix.
	**/
	@:op(A * B)
	public static inline function mult5(self:godot.Transform3D, other:godot.AABB):godot.AABB {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if the components of both transforms are exactly equal.
		[b]Note:[/b] Due to floating-point precision errors, consider using [method is_equal_approx] instead, which is more reliable.
	**/
	@:op(A == B)
	public static inline function eq2(self:godot.Transform3D, other:godot.Transform3D):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if the components of both transforms are not equal.
		[b]Note:[/b] Due to floating-point precision errors, consider using [method is_equal_approx] instead, which is more reliable.
	**/
	@:op(A != B)
	public static inline function notEq2(self:godot.Transform3D, other:godot.Transform3D):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	/**
		Transforms (multiplies) this transform by the [param right] transform.
		This is the operation performed between parent and child [Node3D]s.
		[b]Note:[/b] If you need to only modify one attribute of this transform, consider using one of the following methods, instead:
		- For translation, see [method translated] or [method translated_local].
		- For rotation, see [method rotated] or [method rotated_local].
		- For scale, see [method scaled] or [method scaled_local].
	**/
	@:op(A * B)
	public static inline function mult6(self:godot.Transform3D, other:godot.Transform3D):godot.Transform3D {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp(self:godot.Transform3D, other:godot.Dictionary):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp2(self:godot.Transform3D, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	/**
		Transforms (multiplies) every [Vector3] element of the given [PackedVector3Array] by this transformation matrix.
		On larger arrays, this operation is much faster than transforming each [Vector3] individually.
	**/
	@:op(A * B)
	public static inline function mult7(self:godot.Transform3D, other:godot.PackedVector3Array):godot.PackedVector3Array {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) * ({1}))", self, other);
	}
}