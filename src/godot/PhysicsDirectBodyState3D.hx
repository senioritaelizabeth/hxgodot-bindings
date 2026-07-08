/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Provides direct access to a physics body in the [PhysicsServer3D], allowing safe changes to physics properties. This object is passed via the direct state callback of [RigidBody3D], and is intended for changing the direct state of that body. See [method RigidBody3D._integrate_forces].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class PhysicsDirectBodyState3D extends godot.Object {
	public function new();
#if use_properties
	/**
		The timestep (delta) used for the simulation.
	**/
	@:index(null)
	@:getter("get_step")
	@:setter(null)
	public var step(get, never) : Float;
#else

	/**
		The timestep (delta) used for the simulation.
	**/
	@:index(null)
	@:getter("get_step")
	@:setter(null)
	public var step : Float;
#end
#if use_properties
	/**
		The inverse of the mass of the body.
	**/
	@:index(null)
	@:getter("get_inverse_mass")
	@:setter(null)
	public var inverse_mass(get, never) : Float;
#else

	/**
		The inverse of the mass of the body.
	**/
	@:index(null)
	@:getter("get_inverse_mass")
	@:setter(null)
	public var inverse_mass : Float;
#end
#if use_properties
	/**
		The rate at which the body stops rotating, if there are not any other forces moving it.
	**/
	@:index(null)
	@:getter("get_total_angular_damp")
	@:setter(null)
	public var total_angular_damp(get, never) : Float;
#else

	/**
		The rate at which the body stops rotating, if there are not any other forces moving it.
	**/
	@:index(null)
	@:getter("get_total_angular_damp")
	@:setter(null)
	public var total_angular_damp : Float;
#end
#if use_properties
	/**
		The rate at which the body stops moving, if there are not any other forces moving it.
	**/
	@:index(null)
	@:getter("get_total_linear_damp")
	@:setter(null)
	public var total_linear_damp(get, never) : Float;
#else

	/**
		The rate at which the body stops moving, if there are not any other forces moving it.
	**/
	@:index(null)
	@:getter("get_total_linear_damp")
	@:setter(null)
	public var total_linear_damp : Float;
#end
#if use_properties
	/**
		The inverse of the inertia of the body.
	**/
	@:index(null)
	@:getter("get_inverse_inertia")
	@:setter(null)
	public var inverse_inertia(get, never) : godot.Vector3;
#else

	/**
		The inverse of the inertia of the body.
	**/
	@:index(null)
	@:getter("get_inverse_inertia")
	@:setter(null)
	public var inverse_inertia : godot.Vector3;
#end
#if use_properties
	/**
		The inverse of the inertia tensor of the body.
	**/
	@:index(null)
	@:getter("get_inverse_inertia_tensor")
	@:setter(null)
	public var inverse_inertia_tensor(get, never) : godot.Basis;
#else

	/**
		The inverse of the inertia tensor of the body.
	**/
	@:index(null)
	@:getter("get_inverse_inertia_tensor")
	@:setter(null)
	public var inverse_inertia_tensor : godot.Basis;
#end
#if use_properties
	/**
		The total gravity vector being currently applied to this body.
	**/
	@:index(null)
	@:getter("get_total_gravity")
	@:setter(null)
	public var total_gravity(get, never) : godot.Vector3;
#else

	/**
		The total gravity vector being currently applied to this body.
	**/
	@:index(null)
	@:getter("get_total_gravity")
	@:setter(null)
	public var total_gravity : godot.Vector3;
#end
#if use_properties
	/**
		The body's center of mass position relative to the body's center in the global coordinate system.
	**/
	@:index(null)
	@:getter("get_center_of_mass")
	@:setter(null)
	public var center_of_mass(get, never) : godot.Vector3;
#else

	/**
		The body's center of mass position relative to the body's center in the global coordinate system.
	**/
	@:index(null)
	@:getter("get_center_of_mass")
	@:setter(null)
	public var center_of_mass : godot.Vector3;
#end
#if use_properties
	/**
		The body's center of mass position in the body's local coordinate system.
	**/
	@:index(null)
	@:getter("get_center_of_mass_local")
	@:setter(null)
	public var center_of_mass_local(get, never) : godot.Vector3;
#else

	/**
		The body's center of mass position in the body's local coordinate system.
	**/
	@:index(null)
	@:getter("get_center_of_mass_local")
	@:setter(null)
	public var center_of_mass_local : godot.Vector3;
#end
#if use_properties
	@:index(null)
	@:getter("get_principal_inertia_axes")
	@:setter(null)
	public var principal_inertia_axes(get, never) : godot.Basis;
#else

	@:index(null)
	@:getter("get_principal_inertia_axes")
	@:setter(null)
	public var principal_inertia_axes : godot.Basis;
#end
#if use_properties
	/**
		The body's rotational velocity in [i]radians[/i] per second.
	**/
	@:index(null)
	@:getter("get_angular_velocity")
	@:setter("set_angular_velocity")
	@:reassignOnSubfieldEdit(set_angular_velocity_impl, x, y, z)
	public var angular_velocity(get, set) : godot.Vector3;
#else

	/**
		The body's rotational velocity in [i]radians[/i] per second.
	**/
	@:index(null)
	@:getter("get_angular_velocity")
	@:setter("set_angular_velocity")
	public var angular_velocity : godot.Vector3;
#end
#if use_properties
	/**
		The body's linear velocity in units per second.
	**/
	@:index(null)
	@:getter("get_linear_velocity")
	@:setter("set_linear_velocity")
	@:reassignOnSubfieldEdit(set_linear_velocity_impl, x, y, z)
	public var linear_velocity(get, set) : godot.Vector3;
#else

	/**
		The body's linear velocity in units per second.
	**/
	@:index(null)
	@:getter("get_linear_velocity")
	@:setter("set_linear_velocity")
	public var linear_velocity : godot.Vector3;
#end
#if use_properties
	/**
		If [code]true[/code], this body is currently sleeping (not active).
	**/
	@:index(null)
	@:getter("is_sleeping")
	@:setter("set_sleep_state")
	public var sleeping(get, set) : Bool;
#else

	/**
		If [code]true[/code], this body is currently sleeping (not active).
	**/
	@:index(null)
	@:getter("is_sleeping")
	@:setter("set_sleep_state")
	public var sleeping : Bool;
#end
#if use_properties
	/**
		The body's collision layer.
	**/
	@:index(null)
	@:getter("get_collision_layer")
	@:setter("set_collision_layer")
	public var collision_layer(get, set) : Int;
#else

	/**
		The body's collision layer.
	**/
	@:index(null)
	@:getter("get_collision_layer")
	@:setter("set_collision_layer")
	public var collision_layer : Int;
#end
#if use_properties
	/**
		The body's collision mask.
	**/
	@:index(null)
	@:getter("get_collision_mask")
	@:setter("set_collision_mask")
	public var collision_mask(get, set) : Int;
#else

	/**
		The body's collision mask.
	**/
	@:index(null)
	@:getter("get_collision_mask")
	@:setter("set_collision_mask")
	public var collision_mask : Int;
#end
#if use_properties
	/**
		The body's transformation matrix.
	**/
	@:index(null)
	@:getter("get_transform")
	@:setter("set_transform")
	@:reassignOnSubfieldEdit(set_transform_impl, basis, origin)
	public var transform(get, set) : godot.Transform3D;
#else

	/**
		The body's transformation matrix.
	**/
	@:index(null)
	@:getter("get_transform")
	@:setter("set_transform")
	public var transform : godot.Transform3D;
#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_total_gravity")
	public function get_total_gravity():godot.Vector3;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_total_linear_damp")
	public function get_total_linear_damp():Float;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_total_angular_damp")
	public function get_total_angular_damp():Float;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_center_of_mass")
	public function get_center_of_mass():godot.Vector3;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_center_of_mass_local")
	public function get_center_of_mass_local():godot.Vector3;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2716978435.)
	@:hash_compatibility(null)
	@:nativeName("get_principal_inertia_axes")
	public function get_principal_inertia_axes():godot.Basis;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_inverse_mass")
	public function get_inverse_mass():Float;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_inverse_inertia")
	public function get_inverse_inertia():godot.Vector3;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2716978435.)
	@:hash_compatibility(null)
	@:nativeName("get_inverse_inertia_tensor")
	public function get_inverse_inertia_tensor():godot.Basis;
#if use_properties
	public extern inline function set_linear_velocity(v: godot.Vector3): godot.Vector3 {
		set_linear_velocity_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_linear_velocity")
	@:native("set_linear_velocity")
	public function set_linear_velocity_impl(velocity:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_linear_velocity")
	public function set_linear_velocity(velocity:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_linear_velocity")
	public function get_linear_velocity():godot.Vector3;
#if use_properties
	public extern inline function set_angular_velocity(v: godot.Vector3): godot.Vector3 {
		set_angular_velocity_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_angular_velocity")
	@:native("set_angular_velocity")
	public function set_angular_velocity_impl(velocity:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_angular_velocity")
	public function set_angular_velocity(velocity:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_angular_velocity")
	public function get_angular_velocity():godot.Vector3;
#if use_properties
	public extern inline function set_transform(v: godot.Transform3D): godot.Transform3D {
		set_transform_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2952846383.)
	@:hash_compatibility(null)
	@:nativeName("set_transform")
	@:native("set_transform")
	public function set_transform_impl(transform:godot.Transform3D):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2952846383.)
	@:hash_compatibility(null)
	@:nativeName("set_transform")
	public function set_transform(transform:godot.Transform3D):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3229777777.)
	@:hash_compatibility(null)
	@:nativeName("get_transform")
	public function get_transform():godot.Transform3D;
	/**
		Returns the body's velocity at the given relative position.
		[param local_position] is the offset from the body origin in global coordinates.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(192990374)
	@:hash_compatibility(null)
	@:nativeName("get_velocity_at_local_position")
	public function get_velocity_at_local_position(local_position:godot.Vector3):godot.Vector3;
	/**
		Applies a directional impulse without affecting rotation.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
		This is equivalent to using [method apply_impulse] at the body's center of mass.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2007698547)
	@:hash_compatibility(null)
	@:nativeName("apply_central_impulse")
	@:argMeta(0, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(0, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public function apply_central_impulse(@:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?impulse:godot.Vector3):Void;
	/**
		Applies a positioned impulse to the body.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
		[param position] is the offset from the body origin in global coordinates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2754756483.)
	@:hash_compatibility([1002852006])
	@:nativeName("apply_impulse")
	@:argMeta(1, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public function apply_impulse(impulse:godot.Vector3, @:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?position:godot.Vector3):Void;
	/**
		Applies a rotational impulse to the body without affecting the position.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
		[b]Note:[/b] [member inverse_inertia] is required for this to work. To have [member inverse_inertia], an active [CollisionShape3D] must be a child of the node, or you can manually set [member inverse_inertia].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("apply_torque_impulse")
	public function apply_torque_impulse(impulse:godot.Vector3):Void;
	/**
		Applies a directional force without affecting rotation. A force is time dependent and meant to be applied every physics update.
		This is equivalent to using [method apply_force] at the body's center of mass.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2007698547)
	@:hash_compatibility(null)
	@:nativeName("apply_central_force")
	@:argMeta(0, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(0, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public function apply_central_force(@:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?force:godot.Vector3):Void;
	/**
		Applies a positioned force to the body. A force is time dependent and meant to be applied every physics update.
		[param position] is the offset from the body origin in global coordinates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2754756483.)
	@:hash_compatibility([1002852006])
	@:nativeName("apply_force")
	@:argMeta(1, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public function apply_force(force:godot.Vector3, @:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?position:godot.Vector3):Void;
	/**
		Applies a rotational force without affecting position. A force is time dependent and meant to be applied every physics update.
		[b]Note:[/b] [member inverse_inertia] is required for this to work. To have [member inverse_inertia], an active [CollisionShape3D] must be a child of the node, or you can manually set [member inverse_inertia].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("apply_torque")
	public function apply_torque(torque:godot.Vector3):Void;
	/**
		Adds a constant directional force without affecting rotation that keeps being applied over time until cleared with [code]constant_force = Vector3(0, 0, 0)[/code].
		This is equivalent to using [method add_constant_force] at the body's center of mass.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2007698547)
	@:hash_compatibility(null)
	@:nativeName("add_constant_central_force")
	@:argMeta(0, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(0, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public function add_constant_central_force(@:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?force:godot.Vector3):Void;
	/**
		Adds a constant positioned force to the body that keeps being applied over time until cleared with [code]constant_force = Vector3(0, 0, 0)[/code].
		[param position] is the offset from the body origin in global coordinates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2754756483.)
	@:hash_compatibility([1002852006])
	@:nativeName("add_constant_force")
	@:argMeta(1, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public function add_constant_force(force:godot.Vector3, @:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?position:godot.Vector3):Void;
	/**
		Adds a constant rotational force without affecting position that keeps being applied over time until cleared with [code]constant_torque = Vector3(0, 0, 0)[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("add_constant_torque")
	public function add_constant_torque(torque:godot.Vector3):Void;
	/**
		Sets the body's total constant positional forces applied during each physics update.
		See [method add_constant_force] and [method add_constant_central_force].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_constant_force")
	public function set_constant_force(force:godot.Vector3):Void;
	/**
		Returns the body's total constant positional forces applied during each physics update.
		See [method add_constant_force] and [method add_constant_central_force].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_constant_force")
	public function get_constant_force():godot.Vector3;
	/**
		Sets the body's total constant rotational forces applied during each physics update.
		See [method add_constant_torque].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_constant_torque")
	public function set_constant_torque(torque:godot.Vector3):Void;
	/**
		Returns the body's total constant rotational forces applied during each physics update.
		See [method add_constant_torque].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_constant_torque")
	public function get_constant_torque():godot.Vector3;
#if use_properties
	public extern inline function set_sleeping(v: Bool): Bool {
		set_sleeping_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_sleep_state")
	@:native("set_sleeping")
	public function set_sleeping_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_sleep_state")
	@:native("set_sleep_state")
	public function set_sleeping(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_sleeping")
	@:native("is_sleeping")
	public function get_sleeping():Bool;
#if use_properties
	public extern inline function set_collision_layer(v: Int): Int {
		set_collision_layer_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_collision_layer")
	@:native("set_collision_layer")
	@:argMeta(0, ":meta"("uint32"))
	public function set_collision_layer_impl(@:meta("uint32") layer:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_collision_layer")
	@:argMeta(0, ":meta"("uint32"))
	public function set_collision_layer(@:meta("uint32") layer:Int):Void;

#end
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_collision_layer")
	public function get_collision_layer():Int;
#if use_properties
	public extern inline function set_collision_mask(v: Int): Int {
		set_collision_mask_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_collision_mask")
	@:native("set_collision_mask")
	@:argMeta(0, ":meta"("uint32"))
	public function set_collision_mask_impl(@:meta("uint32") mask:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_collision_mask")
	@:argMeta(0, ":meta"("uint32"))
	public function set_collision_mask(@:meta("uint32") mask:Int):Void;

#end
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_collision_mask")
	public function get_collision_mask():Int;
	/**
		Returns the number of contacts this body has with other bodies.
		[b]Note:[/b] By default, this returns 0 unless bodies are configured to monitor contacts. See [member RigidBody3D.contact_monitor].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_contact_count")
	public function get_contact_count():Int;
	/**
		Returns the position of the contact point on the body in the global coordinate system.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_contact_local_position")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_local_position(@:meta("int32") contact_idx:Int):godot.Vector3;
	/**
		Returns the local normal at the contact point.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_contact_local_normal")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_local_normal(@:meta("int32") contact_idx:Int):godot.Vector3;
	/**
		Impulse created by the contact.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_contact_impulse")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_impulse(@:meta("int32") contact_idx:Int):godot.Vector3;
	/**
		Returns the local shape index of the collision.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_contact_local_shape")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_local_shape(@:meta("int32") contact_idx:Int):Int;
	/**
		Returns the linear velocity vector at the body's contact point.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_contact_local_velocity_at_position")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_local_velocity_at_position(@:meta("int32") contact_idx:Int):godot.Vector3;
	/**
		Returns the collider's [RID].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(495598643)
	@:hash_compatibility(null)
	@:nativeName("get_contact_collider")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_collider(@:meta("int32") contact_idx:Int):godot.RID;
	/**
		Returns the position of the contact point on the collider in the global coordinate system.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_contact_collider_position")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_collider_position(@:meta("int32") contact_idx:Int):godot.Vector3;
	/**
		Returns the collider's object id.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_contact_collider_id")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_collider_id(@:meta("int32") contact_idx:Int):Int;
	/**
		Returns the collider object.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3332903315.)
	@:hash_compatibility(null)
	@:nativeName("get_contact_collider_object")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_collider_object(@:meta("int32") contact_idx:Int):godot.Object;
	/**
		Returns the collider's shape index.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_contact_collider_shape")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_collider_shape(@:meta("int32") contact_idx:Int):Int;
	/**
		Returns the linear velocity vector at the collider's contact point.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_contact_collider_velocity_at_position")
	@:argMeta(0, ":meta"("int32"))
	public function get_contact_collider_velocity_at_position(@:meta("int32") contact_idx:Int):godot.Vector3;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_step")
	public function get_step():Float;
	/**
		Updates the body's linear and angular velocity by applying gravity and damping for the equivalent of one physics tick.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("integrate_forces")
	public function integrate_forces():Void;
	/**
		Returns the current state of the space, useful for queries.
	**/
	@:return_value_meta("required")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2069328350)
	@:hash_compatibility(null)
	@:nativeName("get_space_state")
	public function get_space_state():godot.PhysicsDirectSpaceState3D;
}