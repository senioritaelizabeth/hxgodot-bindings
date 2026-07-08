/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A deformable 3D physics mesh. Used to create elastic or deformable objects such as cloth, rubber, or other flexible materials.
	Additionally, [SoftBody3D] is subject to wind forces defined in [Area3D] (see [member Area3D.wind_source_path], [member Area3D.wind_force_magnitude], and [member Area3D.wind_attenuation_factor]).
	[b]Note:[/b] It's recommended to use Jolt Physics when using [SoftBody3D] instead of the default GodotPhysics3D, as Jolt Physics' soft body implementation is faster and more reliable. You can switch the physics engine using the [member ProjectSettings.physics/3d/physics_engine] project setting.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class SoftBody3D extends godot.MeshInstance3D {
	public function new();
#if use_properties
	/**
		The physics layers this SoftBody3D [b]is in[/b]. Collision objects can exist in one or more of 32 different layers. See also [member collision_mask].
		[b]Note:[/b] Object A can detect a contact with object B only if object B is in any of the layers that object A scans. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
	**/
	@:index(null)
	@:getter("get_collision_layer")
	@:setter("set_collision_layer")
	public var collision_layer(get, set) : Int;
#else

	/**
		The physics layers this SoftBody3D [b]is in[/b]. Collision objects can exist in one or more of 32 different layers. See also [member collision_mask].
		[b]Note:[/b] Object A can detect a contact with object B only if object B is in any of the layers that object A scans. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
	**/
	@:index(null)
	@:getter("get_collision_layer")
	@:setter("set_collision_layer")
	public var collision_layer : Int;
#end
#if use_properties
	/**
		The physics layers this SoftBody3D [b]scans[/b]. Collision objects can scan one or more of 32 different layers. See also [member collision_layer].
		[b]Note:[/b] Object A can detect a contact with object B only if object B is in any of the layers that object A scans. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
	**/
	@:index(null)
	@:getter("get_collision_mask")
	@:setter("set_collision_mask")
	public var collision_mask(get, set) : Int;
#else

	/**
		The physics layers this SoftBody3D [b]scans[/b]. Collision objects can scan one or more of 32 different layers. See also [member collision_layer].
		[b]Note:[/b] Object A can detect a contact with object B only if object B is in any of the layers that object A scans. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
	**/
	@:index(null)
	@:getter("get_collision_mask")
	@:setter("set_collision_mask")
	public var collision_mask : Int;
#end
#if use_properties
	/**
		[NodePath] to a [CollisionObject3D] this SoftBody3D should avoid clipping.
	**/
	@:index(null)
	@:getter("get_parent_collision_ignore")
	@:setter("set_parent_collision_ignore")
	@:reassignOnSubfieldEdit(set_parent_collision_ignore_impl)
	public var parent_collision_ignore(get, set) : godot.NodePath;
#else

	/**
		[NodePath] to a [CollisionObject3D] this SoftBody3D should avoid clipping.
	**/
	@:index(null)
	@:getter("get_parent_collision_ignore")
	@:setter("set_parent_collision_ignore")
	public var parent_collision_ignore : godot.NodePath;
#end
#if use_properties
	/**
		Increasing this value will improve the resulting simulation, but can affect performance. Use with care.
	**/
	@:index(null)
	@:getter("get_simulation_precision")
	@:setter("set_simulation_precision")
	public var simulation_precision(get, set) : Int;
#else

	/**
		Increasing this value will improve the resulting simulation, but can affect performance. Use with care.
	**/
	@:index(null)
	@:getter("get_simulation_precision")
	@:setter("set_simulation_precision")
	public var simulation_precision : Int;
#end
#if use_properties
	/**
		The SoftBody3D's mass.
		[b]Note:[/b] When using Jolt Physics, the default value of this property will instead be [code]0.0[/code], which will cause the body to automatically calculate the mass to 1 kg per point. This is a bug, which will be fixed in Godot 4.7.
	**/
	@:index(null)
	@:getter("get_total_mass")
	@:setter("set_total_mass")
	public var total_mass(get, set) : Float;
#else

	/**
		The SoftBody3D's mass.
		[b]Note:[/b] When using Jolt Physics, the default value of this property will instead be [code]0.0[/code], which will cause the body to automatically calculate the mass to 1 kg per point. This is a bug, which will be fixed in Godot 4.7.
	**/
	@:index(null)
	@:getter("get_total_mass")
	@:setter("set_total_mass")
	public var total_mass : Float;
#end
#if use_properties
	/**
		Higher values will result in a stiffer body, while lower values will increase the body's ability to bend. The value can be between [code]0.0[/code] and [code]1.0[/code] (inclusive).
	**/
	@:index(null)
	@:getter("get_linear_stiffness")
	@:setter("set_linear_stiffness")
	public var linear_stiffness(get, set) : Float;
#else

	/**
		Higher values will result in a stiffer body, while lower values will increase the body's ability to bend. The value can be between [code]0.0[/code] and [code]1.0[/code] (inclusive).
	**/
	@:index(null)
	@:getter("get_linear_stiffness")
	@:setter("set_linear_stiffness")
	public var linear_stiffness : Float;
#end
#if use_properties
	/**
		Scales the rest lengths of [SoftBody3D]'s edge constraints. Positive values shrink the mesh, while negative values expand it. For example, a value of [code]0.1[/code] shortens the edges of the mesh by 10%, while [code]-0.1[/code] expands the edges by 10%.
		[b]Note:[/b] [member shrinking_factor] is best used on surface meshes with pinned points.
	**/
	@:index(null)
	@:getter("get_shrinking_factor")
	@:setter("set_shrinking_factor")
	public var shrinking_factor(get, set) : Float;
#else

	/**
		Scales the rest lengths of [SoftBody3D]'s edge constraints. Positive values shrink the mesh, while negative values expand it. For example, a value of [code]0.1[/code] shortens the edges of the mesh by 10%, while [code]-0.1[/code] expands the edges by 10%.
		[b]Note:[/b] [member shrinking_factor] is best used on surface meshes with pinned points.
	**/
	@:index(null)
	@:getter("get_shrinking_factor")
	@:setter("set_shrinking_factor")
	public var shrinking_factor : Float;
#end
#if use_properties
	/**
		The pressure coefficient of this soft body. Simulate pressure build-up from inside this body. Higher values increase the strength of this effect.
	**/
	@:index(null)
	@:getter("get_pressure_coefficient")
	@:setter("set_pressure_coefficient")
	public var pressure_coefficient(get, set) : Float;
#else

	/**
		The pressure coefficient of this soft body. Simulate pressure build-up from inside this body. Higher values increase the strength of this effect.
	**/
	@:index(null)
	@:getter("get_pressure_coefficient")
	@:setter("set_pressure_coefficient")
	public var pressure_coefficient : Float;
#end
#if use_properties
	/**
		The body's damping coefficient. Higher values will slow down the body more noticeably when forces are applied.
	**/
	@:index(null)
	@:getter("get_damping_coefficient")
	@:setter("set_damping_coefficient")
	public var damping_coefficient(get, set) : Float;
#else

	/**
		The body's damping coefficient. Higher values will slow down the body more noticeably when forces are applied.
	**/
	@:index(null)
	@:getter("get_damping_coefficient")
	@:setter("set_damping_coefficient")
	public var damping_coefficient : Float;
#end
#if use_properties
	/**
		The body's drag coefficient. Higher values increase this body's air resistance.
		[b]Note:[/b] This value is currently unused by Godot's default physics implementation.
	**/
	@:index(null)
	@:getter("get_drag_coefficient")
	@:setter("set_drag_coefficient")
	public var drag_coefficient(get, set) : Float;
#else

	/**
		The body's drag coefficient. Higher values increase this body's air resistance.
		[b]Note:[/b] This value is currently unused by Godot's default physics implementation.
	**/
	@:index(null)
	@:getter("get_drag_coefficient")
	@:setter("set_drag_coefficient")
	public var drag_coefficient : Float;
#end
#if use_properties
	/**
		If [code]true[/code], the [SoftBody3D] will respond to [RayCast3D]s.
	**/
	@:index(null)
	@:getter("is_ray_pickable")
	@:setter("set_ray_pickable")
	public var ray_pickable(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [SoftBody3D] will respond to [RayCast3D]s.
	**/
	@:index(null)
	@:getter("is_ray_pickable")
	@:setter("set_ray_pickable")
	public var ray_pickable : Bool;
#end
#if !use_properties
	/**
		Defines the behavior in physics when [member Node.process_mode] is set to [constant Node.PROCESS_MODE_DISABLED].
	**/
	@:index(null)
	@:getter("get_disable_mode")
	@:setter("set_disable_mode")
	public var disable_mode : Int;
#end
	/**
		Returns the internal [RID] used by the [PhysicsServer3D] for this body.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_physics_rid")
	public function get_physics_rid():godot.RID;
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
	public function set_collision_mask_impl(@:meta("uint32") collision_mask:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_collision_mask")
	@:argMeta(0, ":meta"("uint32"))
	public function set_collision_mask(@:meta("uint32") collision_mask:Int):Void;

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
	public function set_collision_layer_impl(@:meta("uint32") collision_layer:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_collision_layer")
	@:argMeta(0, ":meta"("uint32"))
	public function set_collision_layer(@:meta("uint32") collision_layer:Int):Void;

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
	/**
		Based on [param value], enables or disables the specified layer in the [member collision_mask], given a [param layer_number] between 1 and 32.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_collision_mask_value")
	@:argMeta(0, ":meta"("int32"))
	public function set_collision_mask_value(@:meta("int32") layer_number:Int, value:Bool):Void;
	/**
		Returns whether or not the specified layer of the [member collision_mask] is enabled, given a [param layer_number] between 1 and 32.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("get_collision_mask_value")
	@:argMeta(0, ":meta"("int32"))
	public function get_collision_mask_value(@:meta("int32") layer_number:Int):Bool;
	/**
		Based on [param value], enables or disables the specified layer in the [member collision_layer], given a [param layer_number] between 1 and 32.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_collision_layer_value")
	@:argMeta(0, ":meta"("int32"))
	public function set_collision_layer_value(@:meta("int32") layer_number:Int, value:Bool):Void;
	/**
		Returns whether or not the specified layer of the [member collision_layer] is enabled, given a [param layer_number] between 1 and 32.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("get_collision_layer_value")
	@:argMeta(0, ":meta"("int32"))
	public function get_collision_layer_value(@:meta("int32") layer_number:Int):Bool;
#if use_properties
	public extern inline function set_parent_collision_ignore(v: godot.NodePath): godot.NodePath {
		set_parent_collision_ignore_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_parent_collision_ignore")
	@:native("set_parent_collision_ignore")
	public function set_parent_collision_ignore_impl(parent_collision_ignore:godot.NodePath):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_parent_collision_ignore")
	public function set_parent_collision_ignore(parent_collision_ignore:godot.NodePath):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4075236667.)
	@:hash_compatibility(null)
	@:nativeName("get_parent_collision_ignore")
	public function get_parent_collision_ignore():godot.NodePath;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1104158384)
	@:hash_compatibility(null)
	@:nativeName("set_disable_mode")
	public function set_disable_mode(mode:godot.SoftBody3D_DisableMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4135042476.)
	@:hash_compatibility(null)
	@:nativeName("get_disable_mode")
	public function get_disable_mode():godot.SoftBody3D_DisableMode;
	/**
		Returns an array of nodes that were added as collision exceptions for this body.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("get_collision_exceptions")
	public function get_collision_exceptions():Array<godot.PhysicsBody3D>;
	/**
		Adds a body to the list of bodies that this body can't collide with.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("add_collision_exception_with")
	@:argMeta(0, ":meta"("required"))
	public function add_collision_exception_with(@:meta("required") body:godot.Node):Void;
	/**
		Removes a body from the list of bodies that this body can't collide with.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("remove_collision_exception_with")
	@:argMeta(0, ":meta"("required"))
	public function remove_collision_exception_with(@:meta("required") body:godot.Node):Void;
#if use_properties
	public extern inline function set_simulation_precision(v: Int): Int {
		set_simulation_precision_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_simulation_precision")
	@:native("set_simulation_precision")
	@:argMeta(0, ":meta"("int32"))
	public function set_simulation_precision_impl(@:meta("int32") simulation_precision:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_simulation_precision")
	@:argMeta(0, ":meta"("int32"))
	public function set_simulation_precision(@:meta("int32") simulation_precision:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_simulation_precision")
	public function get_simulation_precision():Int;
#if use_properties
	public extern inline function set_total_mass(v: Float): Float {
		set_total_mass_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_total_mass")
	@:native("set_total_mass")
	@:argMeta(0, ":meta"("float"))
	public function set_total_mass_impl(@:meta("float") mass:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_total_mass")
	@:argMeta(0, ":meta"("float"))
	public function set_total_mass(@:meta("float") mass:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_total_mass")
	public function get_total_mass():Float;
#if use_properties
	public extern inline function set_linear_stiffness(v: Float): Float {
		set_linear_stiffness_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_linear_stiffness")
	@:native("set_linear_stiffness")
	@:argMeta(0, ":meta"("float"))
	public function set_linear_stiffness_impl(@:meta("float") linear_stiffness:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_linear_stiffness")
	@:argMeta(0, ":meta"("float"))
	public function set_linear_stiffness(@:meta("float") linear_stiffness:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_linear_stiffness")
	public function get_linear_stiffness():Float;
#if use_properties
	public extern inline function set_shrinking_factor(v: Float): Float {
		set_shrinking_factor_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_shrinking_factor")
	@:native("set_shrinking_factor")
	@:argMeta(0, ":meta"("float"))
	public function set_shrinking_factor_impl(@:meta("float") shrinking_factor:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_shrinking_factor")
	@:argMeta(0, ":meta"("float"))
	public function set_shrinking_factor(@:meta("float") shrinking_factor:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_shrinking_factor")
	public function get_shrinking_factor():Float;
#if use_properties
	public extern inline function set_pressure_coefficient(v: Float): Float {
		set_pressure_coefficient_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_pressure_coefficient")
	@:native("set_pressure_coefficient")
	@:argMeta(0, ":meta"("float"))
	public function set_pressure_coefficient_impl(@:meta("float") pressure_coefficient:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_pressure_coefficient")
	@:argMeta(0, ":meta"("float"))
	public function set_pressure_coefficient(@:meta("float") pressure_coefficient:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_pressure_coefficient")
	public function get_pressure_coefficient():Float;
#if use_properties
	public extern inline function set_damping_coefficient(v: Float): Float {
		set_damping_coefficient_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_damping_coefficient")
	@:native("set_damping_coefficient")
	@:argMeta(0, ":meta"("float"))
	public function set_damping_coefficient_impl(@:meta("float") damping_coefficient:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_damping_coefficient")
	@:argMeta(0, ":meta"("float"))
	public function set_damping_coefficient(@:meta("float") damping_coefficient:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_damping_coefficient")
	public function get_damping_coefficient():Float;
#if use_properties
	public extern inline function set_drag_coefficient(v: Float): Float {
		set_drag_coefficient_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_drag_coefficient")
	@:native("set_drag_coefficient")
	@:argMeta(0, ":meta"("float"))
	public function set_drag_coefficient_impl(@:meta("float") drag_coefficient:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_drag_coefficient")
	@:argMeta(0, ":meta"("float"))
	public function set_drag_coefficient(@:meta("float") drag_coefficient:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_drag_coefficient")
	public function get_drag_coefficient():Float;
	/**
		Returns local translation of a vertex in the surface array.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(871989493)
	@:hash_compatibility(null)
	@:nativeName("get_point_transform")
	@:argMeta(0, ":meta"("int32"))
	public function get_point_transform(@:meta("int32") point_index:Int):godot.Vector3;
	/**
		Applies an impulse to a point.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1530502735)
	@:hash_compatibility(null)
	@:nativeName("apply_impulse")
	@:argMeta(0, ":meta"("int32"))
	public function apply_impulse(@:meta("int32") point_index:Int, impulse:godot.Vector3):Void;
	/**
		Applies a force to a point. A force is time dependent and meant to be applied every physics update.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1530502735)
	@:hash_compatibility(null)
	@:nativeName("apply_force")
	@:argMeta(0, ":meta"("int32"))
	public function apply_force(@:meta("int32") point_index:Int, force:godot.Vector3):Void;
	/**
		Distributes and applies an impulse to all points.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("apply_central_impulse")
	public function apply_central_impulse(impulse:godot.Vector3):Void;
	/**
		Distributes and applies a force to all points. A force is time dependent and meant to be applied every physics update.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("apply_central_force")
	public function apply_central_force(force:godot.Vector3):Void;
	/**
		Sets the pinned state of a surface vertex. When set to [code]true[/code], the optional [param attachment_path] can define a [Node3D] the pinned vertex will be attached to.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(528784402)
	@:hash_compatibility([3814935226.])
	@:nativeName("set_point_pinned")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(2, ":default_value"("NodePath(\"\")"))
	#if gdscript @:argMeta(2, ":noNullPad"("NodePath(\"\")")) #end
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("-1"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1")) #end
	public function set_point_pinned(@:meta("int32") point_index:Int, pinned:Bool, @:default_value("NodePath(\"\")") #if gdscript @:noNullPad("NodePath(\"\")") #end ?attachment_path:godot.NodePath, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end insert_at:Int = -1):Void;
	/**
		Returns [code]true[/code] if vertex is set to pinned.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_point_pinned")
	@:argMeta(0, ":meta"("int32"))
	public function is_point_pinned(@:meta("int32") point_index:Int):Bool;
#if use_properties
	public extern inline function set_ray_pickable(v: Bool): Bool {
		set_ray_pickable_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_ray_pickable")
	@:native("set_ray_pickable")
	public function set_ray_pickable_impl(ray_pickable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_ray_pickable")
	public function set_ray_pickable(ray_pickable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_ray_pickable")
	@:native("is_ray_pickable")
	public function get_ray_pickable():Bool;
}