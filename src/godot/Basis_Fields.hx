/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:generated_godot_api @:bindings_api_type("builtin_classes") @:indexing_return_type("Vector3") @:is_keyed(false) @:has_destructor(false) @:copyType @:noCompletion @:avoid_temporaries @:nativeName("Basis") extern class Basis_Fields {
	/**
		Constructs a [Basis] identical to [constant IDENTITY].
		[b]Note:[/b] In C#, this constructs a [Basis] with all of its components set to [constant Vector3.ZERO].
	**/
	@:overload(function(from:godot.Basis):Void { })
	@:overload(function(from:godot.Quaternion):Void { })
	@:overload(function(axis:godot.Vector3, angle:Float):Void { })
	@:overload(function(x_axis:godot.Vector3, y_axis:godot.Vector3, z_axis:godot.Vector3):Void { })
	@:overload(function(xx:Float, xy:Float, xz:Float, yx:Float, yy:Float, yz:Float, zx:Float, zy:Float, zz:Float):Void { })
	public function new();
	/**
		The basis's X axis, and the column [code]0[/code] of the matrix.
		On the identity basis, this vector points right ([constant Vector3.RIGHT]).
	**/
	public var x : godot.Vector3;
	/**
		The basis's Y axis, and the column [code]1[/code] of the matrix.
		On the identity basis, this vector points up ([constant Vector3.UP]).
	**/
	public var y : godot.Vector3;
	/**
		The basis's Z axis, and the column [code]2[/code] of the matrix.
		On the identity basis, this vector points back ([constant Vector3.BACK]).
	**/
	public var z : godot.Vector3;
#if gdscript
	/**
		The identity [Basis]. This is an orthonormal basis with no rotation, no shear, and a scale of [constant Vector3.ONE]. This also means that:
		- The [member x] points right ([constant Vector3.RIGHT]);
		- The [member y] points up ([constant Vector3.UP]);
		- The [member z] points back ([constant Vector3.BACK]).
		[codeblock]
		var basis = Basis.IDENTITY
		print("| X | Y | Z")
		print("| %.f | %.f | %.f" % [basis.x.x, basis.y.x, basis.z.x])
		print("| %.f | %.f | %.f" % [basis.x.y, basis.y.y, basis.z.y])
		print("| %.f | %.f | %.f" % [basis.x.z, basis.y.z, basis.z.z])
		# Prints:
		# | X | Y | Z
		# | 1 | 0 | 0
		# | 0 | 1 | 0
		# | 0 | 0 | 1
		[/codeblock]
		If a [Vector3] or another [Basis] is transformed (multiplied) by this constant, no transformation occurs.
		[b]Note:[/b] In GDScript, this constant is equivalent to creating a [constructor Basis] without any arguments. It can be used to make your code clearer, and for consistency with C#.
	**/
	@:value("Basis(1, 0, 0, 0, 1, 0, 0, 0, 1)")
	public static var IDENTITY : godot.Basis;
#else
	/**
		The identity [Basis]. This is an orthonormal basis with no rotation, no shear, and a scale of [constant Vector3.ONE]. This also means that:
		- The [member x] points right ([constant Vector3.RIGHT]);
		- The [member y] points up ([constant Vector3.UP]);
		- The [member z] points back ([constant Vector3.BACK]).
		[codeblock]
		var basis = Basis.IDENTITY
		print("| X | Y | Z")
		print("| %.f | %.f | %.f" % [basis.x.x, basis.y.x, basis.z.x])
		print("| %.f | %.f | %.f" % [basis.x.y, basis.y.y, basis.z.y])
		print("| %.f | %.f | %.f" % [basis.x.z, basis.y.z, basis.z.z])
		# Prints:
		# | X | Y | Z
		# | 1 | 0 | 0
		# | 0 | 1 | 0
		# | 0 | 0 | 1
		[/codeblock]
		If a [Vector3] or another [Basis] is transformed (multiplied) by this constant, no transformation occurs.
		[b]Note:[/b] In GDScript, this constant is equivalent to creating a [constructor Basis] without any arguments. It can be used to make your code clearer, and for consistency with C#.
	**/
	@:value("Basis(1, 0, 0, 0, 1, 0, 0, 0, 1)")
	public static var IDENTITY(get, never) : godot.Basis;

	public static extern inline function get_IDENTITY() return new Basis(1, 0, 0, 0, 1, 0, 0, 0, 1);
#end
#if gdscript
	/**
		When any basis is multiplied by [constant FLIP_X], it negates all components of the [member x] axis (the X column).
		When [constant FLIP_X] is multiplied by any basis, it negates the [member Vector3.x] component of all axes (the X row).
	**/
	@:value("Basis(-1, 0, 0, 0, 1, 0, 0, 0, 1)")
	public static var FLIP_X : godot.Basis;
#else
	/**
		When any basis is multiplied by [constant FLIP_X], it negates all components of the [member x] axis (the X column).
		When [constant FLIP_X] is multiplied by any basis, it negates the [member Vector3.x] component of all axes (the X row).
	**/
	@:value("Basis(-1, 0, 0, 0, 1, 0, 0, 0, 1)")
	public static var FLIP_X(get, never) : godot.Basis;

	public static extern inline function get_FLIP_X() return new Basis(-1, 0, 0, 0, 1, 0, 0, 0, 1);
#end
#if gdscript
	/**
		When any basis is multiplied by [constant FLIP_Y], it negates all components of the [member y] axis (the Y column).
		When [constant FLIP_Y] is multiplied by any basis, it negates the [member Vector3.y] component of all axes (the Y row).
	**/
	@:value("Basis(1, 0, 0, 0, -1, 0, 0, 0, 1)")
	public static var FLIP_Y : godot.Basis;
#else
	/**
		When any basis is multiplied by [constant FLIP_Y], it negates all components of the [member y] axis (the Y column).
		When [constant FLIP_Y] is multiplied by any basis, it negates the [member Vector3.y] component of all axes (the Y row).
	**/
	@:value("Basis(1, 0, 0, 0, -1, 0, 0, 0, 1)")
	public static var FLIP_Y(get, never) : godot.Basis;

	public static extern inline function get_FLIP_Y() return new Basis(1, 0, 0, 0, -1, 0, 0, 0, 1);
#end
#if gdscript
	/**
		When any basis is multiplied by [constant FLIP_Z], it negates all components of the [member z] axis (the Z column).
		When [constant FLIP_Z] is multiplied by any basis, it negates the [member Vector3.z] component of all axes (the Z row).
	**/
	@:value("Basis(1, 0, 0, 0, 1, 0, 0, 0, -1)")
	public static var FLIP_Z : godot.Basis;
#else
	/**
		When any basis is multiplied by [constant FLIP_Z], it negates all components of the [member z] axis (the Z column).
		When [constant FLIP_Z] is multiplied by any basis, it negates the [member Vector3.z] component of all axes (the Z row).
	**/
	@:value("Basis(1, 0, 0, 0, 1, 0, 0, 0, -1)")
	public static var FLIP_Z(get, never) : godot.Basis;

	public static extern inline function get_FLIP_Z() return new Basis(1, 0, 0, 0, 1, 0, 0, 0, -1);
#end
	/**
		Returns the [url=https://en.wikipedia.org/wiki/Invertible_matrix]inverse of this basis's matrix[/url].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(594669093)
	@:nativeName("inverse")
	public function inverse():godot.Basis;
	/**
		Returns the transposed version of this basis. This turns the basis matrix's columns into rows, and its rows into columns.
		[codeblocks]
		[gdscript]
		var my_basis = Basis(
			Vector3(1, 2, 3),
			Vector3(4, 5, 6),
			Vector3(7, 8, 9)
		)
		my_basis = my_basis.transposed()
		
		print(my_basis.x) # Prints (1.0, 4.0, 7.0)
		print(my_basis.y) # Prints (2.0, 5.0, 8.0)
		print(my_basis.z) # Prints (3.0, 6.0, 9.0)
		[/gdscript]
		[csharp]
		var myBasis = new Basis(
			new Vector3(1.0f, 2.0f, 3.0f),
			new Vector3(4.0f, 5.0f, 6.0f),
			new Vector3(7.0f, 8.0f, 9.0f)
		);
		myBasis = myBasis.Transposed();
		
		GD.Print(myBasis.X); // Prints (1, 4, 7)
		GD.Print(myBasis.Y); // Prints (2, 5, 8)
		GD.Print(myBasis.Z); // Prints (3, 6, 9)
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(594669093)
	@:nativeName("transposed")
	public function transposed():godot.Basis;
	/**
		Returns the orthonormalized version of this basis. An orthonormal basis is both [i]orthogonal[/i] (the axes are perpendicular to each other) and [i]normalized[/i] (the axes have a length of [code]1.0[/code]), which also means it can only represent a rotation.
		It is often useful to call this method to avoid rounding errors on a rotating basis:
		[codeblocks]
		[gdscript]
		# Rotate this Node3D every frame.
		func _process(delta):
			basis = basis.rotated(Vector3.UP, TAU * delta)
			basis = basis.rotated(Vector3.RIGHT, TAU * delta)
			basis = basis.orthonormalized()
		[/gdscript]
		[csharp]
		// Rotate this Node3D every frame.
		public override void _Process(double delta)
		{
			Basis = Basis.Rotated(Vector3.Up, Mathf.Tau * (float)delta)
					.Rotated(Vector3.Right, Mathf.Tau * (float)delta)
					.Orthonormalized();
		}
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(594669093)
	@:nativeName("orthonormalized")
	public function orthonormalized():godot.Basis;
	/**
		Returns the [url=https://en.wikipedia.org/wiki/Determinant]determinant[/url] of this basis's matrix. For advanced math, this number can be used to determine a few attributes:
		- If the determinant is exactly [code]0.0[/code], the basis is not invertible (see [method inverse]).
		- If the determinant is a negative number, the basis represents a negative scale.
		[b]Note:[/b] If the basis's scale is the same for every axis, its determinant is always that scale by the power of 3.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(466405837)
	@:nativeName("determinant")
	public function determinant():Float;
	/**
		Returns a copy of this basis rotated around the given [param axis] by the given [param angle] (in radians).
		The [param axis] must be a normalized vector (see [method Vector3.normalized]). If [param angle] is positive, the basis is rotated counter-clockwise around the axis.
		[codeblocks]
		[gdscript]
		var my_basis = Basis.IDENTITY
		var angle = TAU / 2
		
		my_basis = my_basis.rotated(Vector3.UP, angle)    # Rotate around the up axis (yaw).
		my_basis = my_basis.rotated(Vector3.RIGHT, angle) # Rotate around the right axis (pitch).
		my_basis = my_basis.rotated(Vector3.BACK, angle)  # Rotate around the back axis (roll).
		[/gdscript]
		[csharp]
		var myBasis = Basis.Identity;
		var angle = Mathf.Tau / 2.0f;
		
		myBasis = myBasis.Rotated(Vector3.Up, angle);    // Rotate around the up axis (yaw).
		myBasis = myBasis.Rotated(Vector3.Right, angle); // Rotate around the right axis (pitch).
		myBasis = myBasis.Rotated(Vector3.Back, angle);  // Rotate around the back axis (roll).
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1998708965)
	@:nativeName("rotated")
	public function rotated(@:default_value(null) axis:godot.Vector3, @:default_value(null) angle:Float):godot.Basis;
	/**
		Returns this basis with each axis's components scaled by the given [param scale]'s components.
		The basis matrix's rows are multiplied by [param scale]'s components. This operation is a global scale (relative to the parent).
		[codeblocks]
		[gdscript]
		var my_basis = Basis(
			Vector3(1, 1, 1),
			Vector3(2, 2, 2),
			Vector3(3, 3, 3)
		)
		my_basis = my_basis.scaled(Vector3(0, 2, -2))
		
		print(my_basis.x) # Prints (0.0, 2.0, -2.0)
		print(my_basis.y) # Prints (0.0, 4.0, -4.0)
		print(my_basis.z) # Prints (0.0, 6.0, -6.0)
		[/gdscript]
		[csharp]
		var myBasis = new Basis(
			new Vector3(1.0f, 1.0f, 1.0f),
			new Vector3(2.0f, 2.0f, 2.0f),
			new Vector3(3.0f, 3.0f, 3.0f)
		);
		myBasis = myBasis.Scaled(new Vector3(0.0f, 2.0f, -2.0f));
		
		GD.Print(myBasis.X); // Prints (0, 2, -2)
		GD.Print(myBasis.Y); // Prints (0, 4, -4)
		GD.Print(myBasis.Z); // Prints (0, 6, -6)
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3934786792.)
	@:nativeName("scaled")
	public function scaled(@:default_value(null) scale:godot.Vector3):godot.Basis;
	/**
		Returns this basis with each axis scaled by the corresponding component in the given [param scale].
		The basis matrix's columns are multiplied by [param scale]'s components. This operation is a local scale (relative to self).
		[codeblocks]
		[gdscript]
		var my_basis = Basis(
		    Vector3(1, 1, 1),
		    Vector3(2, 2, 2),
		    Vector3(3, 3, 3)
		)
		my_basis = my_basis.scaled_local(Vector3(0, 2, -2))
		
		print(my_basis.x) # Prints (0.0, 0.0, 0.0)
		print(my_basis.y) # Prints (4.0, 4.0, 4.0)
		print(my_basis.z) # Prints (-6.0, -6.0, -6.0)
		[/gdscript]
		[csharp]
		var myBasis = new Basis(
		    new Vector3(1.0f, 1.0f, 1.0f),
		    new Vector3(2.0f, 2.0f, 2.0f),
		    new Vector3(3.0f, 3.0f, 3.0f)
		);
		myBasis = myBasis.ScaledLocal(new Vector3(0.0f, 2.0f, -2.0f));
		
		GD.Print(myBasis.X); // Prints (0, 0, 0)
		GD.Print(myBasis.Y); // Prints (4, 4, 4)
		GD.Print(myBasis.Z); // Prints (-6, -6, -6)
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3934786792.)
	@:nativeName("scaled_local")
	public function scaled_local(@:default_value(null) scale:godot.Vector3):godot.Basis;
	/**
		Returns the length of each axis of this basis, as a [Vector3]. If the basis is not sheared, this value is the scaling factor. It is not affected by rotation.
		[codeblocks]
		[gdscript]
		var my_basis = Basis(
			Vector3(2, 0, 0),
			Vector3(0, 4, 0),
			Vector3(0, 0, 8)
		)
		# Rotating the Basis in any way preserves its scale.
		my_basis = my_basis.rotated(Vector3.UP, TAU / 2)
		my_basis = my_basis.rotated(Vector3.RIGHT, TAU / 4)
		
		print(my_basis.get_scale()) # Prints (2.0, 4.0, 8.0)
		[/gdscript]
		[csharp]
		var myBasis = new Basis(
			Vector3(2.0f, 0.0f, 0.0f),
			Vector3(0.0f, 4.0f, 0.0f),
			Vector3(0.0f, 0.0f, 8.0f)
		);
		// Rotating the Basis in any way preserves its scale.
		myBasis = myBasis.Rotated(Vector3.Up, Mathf.Tau / 2.0f);
		myBasis = myBasis.Rotated(Vector3.Right, Mathf.Tau / 4.0f);
		
		GD.Print(myBasis.Scale); // Prints (2, 4, 8)
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] If the value returned by [method determinant] is negative, the scale is also negative.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1776574132)
	@:nativeName("get_scale")
	public function get_scale():godot.Vector3;
	/**
		Returns this basis's rotation as a [Vector3] of [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians. For the returned value:
		- The [member Vector3.x] contains the angle around the [member x] axis (pitch);
		- The [member Vector3.y] contains the angle around the [member y] axis (yaw);
		- The [member Vector3.z] contains the angle around the [member z] axis (roll).
		The order of each consecutive rotation can be changed with [param order] (see [enum EulerOrder] constants). In Godot, Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used ([constant EULER_ORDER_YXZ]): since we are decomposing, local Z (roll) is calculated first, then local X (pitch), and lastly local Y (yaw). When using the opposite method [method from_euler] to compose a rotation, this order is reversed.
		[b]Note:[/b] For this method to return correctly, the basis needs to be [i]orthonormal[/i] (see [method orthonormalized]).
		[b]Note:[/b] Euler angles are much more intuitive but are not suitable for 3D math. Because of this, consider using the [method get_rotation_quaternion] method instead, which returns a [Quaternion].
		[b]Note:[/b] In the Inspector dock, a basis's rotation is often displayed in Euler angles (in degrees), as is the case with the [member Node3D.rotation] property.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1394941017)
	@:nativeName("get_euler")
	public function get_euler(@:default_value("2") ?order:Int):godot.Vector3;
	/**
		Returns the transposed dot product between [param with] and the [member x] axis (see [method transposed]).
		This is equivalent to [code]basis.x.dot(vector)[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1047977935)
	@:nativeName("tdotx")
	public function tdotx(@:default_value(null) with:godot.Vector3):Float;
	/**
		Returns the transposed dot product between [param with] and the [member y] axis (see [method transposed]).
		This is equivalent to [code]basis.y.dot(vector)[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1047977935)
	@:nativeName("tdoty")
	public function tdoty(@:default_value(null) with:godot.Vector3):Float;
	/**
		Returns the transposed dot product between [param with] and the [member z] axis (see [method transposed]).
		This is equivalent to [code]basis.z.dot(vector)[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1047977935)
	@:nativeName("tdotz")
	public function tdotz(@:default_value(null) with:godot.Vector3):Float;
	/**
		Performs a spherical-linear interpolation with the [param to] basis, given a [param weight]. Both this basis and [param to] should represent a rotation.
		[b]Example:[/b] Smoothly rotate a [Node3D] to the target basis over time, with a [Tween]:
		[codeblock]
		var start_basis = Basis.IDENTITY
		var target_basis = Basis.IDENTITY.rotated(Vector3.UP, TAU / 2)
		
		func _ready():
			create_tween().tween_method(interpolate, 0.0, 1.0, 5.0).set_trans(Tween.TRANS_EXPO)
		
		func interpolate(weight):
			basis = start_basis.slerp(target_basis, weight)
		[/codeblock]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3118673011.)
	@:nativeName("slerp")
	public function slerp(@:default_value(null) to:godot.Basis, @:default_value(null) weight:Float):godot.Basis;
	/**
		Returns [code]true[/code] if this basis is conformal. A conformal basis is both [i]orthogonal[/i] (the axes are perpendicular to each other) and [i]uniform[/i] (the axes share the same length). This method can be especially useful during physics calculations.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_conformal")
	public function is_conformal():Bool;
	/**
		Returns [code]true[/code] if this basis and [param b] are approximately equal, by calling [method @GlobalScope.is_equal_approx] on all vector components.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3165333982.)
	@:nativeName("is_equal_approx")
	public function is_equal_approx(@:default_value(null) b:godot.Basis):Bool;
	/**
		Returns [code]true[/code] if this basis is finite, by calling [method @GlobalScope.is_finite] on all vector components.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_finite")
	public function is_finite():Bool;
	/**
		Returns [code]true[/code] if this basis is orthonormal. An orthonormal basis is both [i]orthogonal[/i] (the axes are perpendicular to each other) and [i]normalized[/i] (the length of every axis is [code]1.0[/code]). This method can be especially useful during physics calculations.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_orthonormal")
	public function is_orthonormal():Bool;
	/**
		Returns this basis's rotation as a [Quaternion].
		[b]Note:[/b] Quaternions are much more suitable for 3D math but are less intuitive. For user interfaces, consider using the [method get_euler] method, which returns Euler angles.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(4274879941.)
	@:nativeName("get_rotation_quaternion")
	public function get_rotation_quaternion():godot.Quaternion;
	/**
		Creates a new [Basis] with a rotation such that the forward axis (-Z) points towards the [param target] position.
		By default, the -Z axis (camera forward) is treated as forward (implies +X is right). If [param use_model_front] is [code]true[/code], the +Z axis (asset front) is treated as forward (implies +X is left) and points toward the [param target] position.
		The up axis (+Y) points as close to the [param up] vector as possible while staying perpendicular to the forward axis. The returned basis is orthonormalized (see [method orthonormalized]).
		The [param target] and the [param up] cannot be [constant Vector3.ZERO], and shouldn't be colinear to avoid unintended rotation around local Z axis.
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(true)
	@:hash(3728732505.)
	@:nativeName("looking_at")
	public static function looking_at(@:default_value(null) target:godot.Vector3, @:default_value("Vector3(0, 1, 0)") ?up:godot.Vector3, @:default_value("false") ?use_model_front:Bool):godot.Basis;
	/**
		Constructs a new [Basis] that only represents scale, with no rotation or shear, from the given [param scale] vector.
		[codeblocks]
		[gdscript]
		var my_basis = Basis.from_scale(Vector3(2, 4, 8))
		
		print(my_basis.x) # Prints (2.0, 0.0, 0.0)
		print(my_basis.y) # Prints (0.0, 4.0, 0.0)
		print(my_basis.z) # Prints (0.0, 0.0, 8.0)
		[/gdscript]
		[csharp]
		var myBasis = Basis.FromScale(new Vector3(2.0f, 4.0f, 8.0f));
		
		GD.Print(myBasis.X); // Prints (2, 0, 0)
		GD.Print(myBasis.Y); // Prints (0, 4, 0)
		GD.Print(myBasis.Z); // Prints (0, 0, 8)
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] In linear algebra, the matrix of this basis is also known as a [url=https://en.wikipedia.org/wiki/Diagonal_matrix]diagonal matrix[/url].
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(true)
	@:hash(3703240166.)
	@:nativeName("from_scale")
	public static function from_scale(@:default_value(null) scale:godot.Vector3):godot.Basis;
	/**
		Constructs a new [Basis] that only represents rotation from the given [Vector3] of [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url], in radians.
		- The [member Vector3.x] should contain the angle around the [member x] axis (pitch);
		- The [member Vector3.y] should contain the angle around the [member y] axis (yaw);
		- The [member Vector3.z] should contain the angle around the [member z] axis (roll).
		[codeblocks]
		[gdscript]
		# Creates a Basis whose z axis points down.
		var my_basis = Basis.from_euler(Vector3(TAU / 4, 0, 0))
		
		print(my_basis.z) # Prints (0.0, -1.0, 0.0)
		[/gdscript]
		[csharp]
		// Creates a Basis whose z axis points down.
		var myBasis = Basis.FromEuler(new Vector3(Mathf.Tau / 4.0f, 0.0f, 0.0f));
		
		GD.Print(myBasis.Z); // Prints (0, -1, 0)
		[/csharp]
		[/codeblocks]
		The order of each consecutive rotation can be changed with [param order] (see [enum EulerOrder] constants). In Godot, Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used ([constant EULER_ORDER_YXZ]): the basis rotates first around the local Y axis (yaw), then local X (pitch), and lastly local Z (roll). When using the opposite method [method get_euler] to decompose a rotation, this order is reversed.
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(true)
	@:hash(2802321791.)
	@:nativeName("from_euler")
	public static function from_euler(@:default_value(null) euler:godot.Vector3, @:default_value("2") ?order:Int):godot.Basis;
}