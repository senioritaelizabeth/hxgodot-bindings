/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base class of [SkeletonModifier3D] to approach the goal by repeating small rotations.
	Each bone chain (setting) has one effector, which is processed in order of the setting list. You can set some limitations for each joint.
	[b]Note:[/b] All the methods in this class take an [code]index[/code] parameter. This parameter specifies which setting list entry to return if the IK has multiple entries (e.g. [code]settings/<index>/target_node[/code]).
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(true) extern class IterateIK3D extends godot.ChainIK3D {
	public function new();
#if use_properties
	/**
		The number of iteration loops used by the IK solver to produce more accurate results.
	**/
	@:index(null)
	@:getter("get_max_iterations")
	@:setter("set_max_iterations")
	public var max_iterations(get, set) : Int;
#else

	/**
		The number of iteration loops used by the IK solver to produce more accurate results.
	**/
	@:index(null)
	@:getter("get_max_iterations")
	@:setter("set_max_iterations")
	public var max_iterations : Int;
#end
#if use_properties
	/**
		The minimum distance between the end bone and the target. If the distance is below this value, the IK solver stops any further iterations.
	**/
	@:index(null)
	@:getter("get_min_distance")
	@:setter("set_min_distance")
	public var min_distance(get, set) : Float;
#else

	/**
		The minimum distance between the end bone and the target. If the distance is below this value, the IK solver stops any further iterations.
	**/
	@:index(null)
	@:getter("get_min_distance")
	@:setter("set_min_distance")
	public var min_distance : Float;
#end
#if use_properties
	/**
		The maximum amount each bone can rotate in a single iteration.
		[b]Note:[/b] This limitation is applied during each iteration. For example, if [member max_iterations] is [code]4[/code] and [member angular_delta_limit] is [code]5[/code] degrees, the maximum rotation possible in a single frame is [code]20[/code] degrees.
	**/
	@:index(null)
	@:getter("get_angular_delta_limit")
	@:setter("set_angular_delta_limit")
	public var angular_delta_limit(get, set) : Float;
#else

	/**
		The maximum amount each bone can rotate in a single iteration.
		[b]Note:[/b] This limitation is applied during each iteration. For example, if [member max_iterations] is [code]4[/code] and [member angular_delta_limit] is [code]5[/code] degrees, the maximum rotation possible in a single frame is [code]20[/code] degrees.
	**/
	@:index(null)
	@:getter("get_angular_delta_limit")
	@:setter("set_angular_delta_limit")
	public var angular_delta_limit : Float;
#end
#if use_properties
	/**
		If [code]false[/code], the result is calculated from the previous frame's [IterateIK3D] result as the initial state.
		If [code]true[/code], the previous frame's [IterateIK3D] result is discarded. At this point, the new result is calculated from the bone pose excluding the [IterateIK3D] as the initial state. This means the result will be always equal as long as the target position and the previous bone pose are the same. However, if [member angular_delta_limit] and [member max_iterations] are set too small, the end bone of the chain will never reach the target.
	**/
	@:index(null)
	@:getter("is_deterministic")
	@:setter("set_deterministic")
	public var deterministic(get, set) : Bool;
#else

	/**
		If [code]false[/code], the result is calculated from the previous frame's [IterateIK3D] result as the initial state.
		If [code]true[/code], the previous frame's [IterateIK3D] result is discarded. At this point, the new result is calculated from the bone pose excluding the [IterateIK3D] as the initial state. This means the result will be always equal as long as the target position and the previous bone pose are the same. However, if [member angular_delta_limit] and [member max_iterations] are set too small, the end bone of the chain will never reach the target.
	**/
	@:index(null)
	@:getter("is_deterministic")
	@:setter("set_deterministic")
	public var deterministic : Bool;
#end
#if use_properties
	/**
		The number of settings.
	**/
	@:index(null)
	@:getter("get_setting_count")
	@:setter("set_setting_count")
	public var setting_count(get, set) : Int;
#else

	/**
		The number of settings.
	**/
	@:index(null)
	@:getter("get_setting_count")
	@:setter("set_setting_count")
	public var setting_count : Int;
#end
#if use_properties
	public extern inline function set_max_iterations(v: Int): Int {
		set_max_iterations_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_max_iterations")
	@:native("set_max_iterations")
	@:argMeta(0, ":meta"("int32"))
	public function set_max_iterations_impl(@:meta("int32") max_iterations:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_max_iterations")
	@:argMeta(0, ":meta"("int32"))
	public function set_max_iterations(@:meta("int32") max_iterations:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_max_iterations")
	public function get_max_iterations():Int;
#if use_properties
	public extern inline function set_min_distance(v: Float): Float {
		set_min_distance_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_min_distance")
	@:native("set_min_distance")
	@:argMeta(0, ":meta"("double"))
	public function set_min_distance_impl(@:meta("double") min_distance:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_min_distance")
	@:argMeta(0, ":meta"("double"))
	public function set_min_distance(@:meta("double") min_distance:Float):Void;

#end
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_min_distance")
	public function get_min_distance():Float;
#if use_properties
	public extern inline function set_angular_delta_limit(v: Float): Float {
		set_angular_delta_limit_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_angular_delta_limit")
	@:native("set_angular_delta_limit")
	@:argMeta(0, ":meta"("double"))
	public function set_angular_delta_limit_impl(@:meta("double") angular_delta_limit:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_angular_delta_limit")
	@:argMeta(0, ":meta"("double"))
	public function set_angular_delta_limit(@:meta("double") angular_delta_limit:Float):Void;

#end
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_angular_delta_limit")
	public function get_angular_delta_limit():Float;
#if use_properties
	public extern inline function set_deterministic(v: Bool): Bool {
		set_deterministic_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_deterministic")
	@:native("set_deterministic")
	public function set_deterministic_impl(deterministic:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_deterministic")
	public function set_deterministic(deterministic:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_deterministic")
	@:native("is_deterministic")
	public function get_deterministic():Bool;
	/**
		Sets the target node that the end bone is trying to reach.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2761262315.)
	@:hash_compatibility(null)
	@:nativeName("set_target_node")
	@:argMeta(0, ":meta"("int32"))
	public function set_target_node(@:meta("int32") index:Int, target_node:godot.NodePath):Void;
	/**
		Returns the target node that the end bone is trying to reach.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(408788394)
	@:hash_compatibility(null)
	@:nativeName("get_target_node")
	@:argMeta(0, ":meta"("int32"))
	public function get_target_node(@:meta("int32") index:Int):godot.NodePath;
	/**
		Sets the rotation axis at [param joint] in the bone chain's joint list.
		The axes are based on the reference pose's space, if [param axis] is [constant SkeletonModifier3D.ROTATION_AXIS_CUSTOM], you can specify any axis.
		In here, the reference pose is the bone pose immediately before processing IK.
		[b]Note:[/b] The rotation axis and the forward vector shouldn't be colinear to avoid unintended rotation since [ChainIK3D] does not factor in twisting forces.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1391134969)
	@:hash_compatibility(null)
	@:nativeName("set_joint_rotation_axis")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_joint_rotation_axis(@:meta("int32") index:Int, @:meta("int32") joint:Int, axis:godot.SkeletonModifier3D_RotationAxis):Void;
	/**
		Returns the rotation axis at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3312594080.)
	@:hash_compatibility(null)
	@:nativeName("get_joint_rotation_axis")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_rotation_axis(@:meta("int32") index:Int, @:meta("int32") joint:Int):godot.SkeletonModifier3D_RotationAxis;
	/**
		Sets the rotation axis vector for the specified joint in the bone chain.
		This vector is normalized by an internal process and represents the axis around which the bone chain can rotate.
		If the vector length is [code]0[/code], it is considered synonymous with [constant SkeletonModifier3D.ROTATION_AXIS_ALL].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2866752138.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_rotation_axis_vector")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_joint_rotation_axis_vector(@:meta("int32") index:Int, @:meta("int32") joint:Int, axis_vector:godot.Vector3):Void;
	/**
		Returns the rotation axis vector for the specified joint in the bone chain. This vector represents the axis around which the joint can rotate. It is determined based on the rotation axis set for the joint.
		If [method get_joint_rotation_axis] is [constant SkeletonModifier3D.ROTATION_AXIS_ALL], this method returns [code]Vector3(0, 0, 0)[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1592972041)
	@:hash_compatibility(null)
	@:nativeName("get_joint_rotation_axis_vector")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_rotation_axis_vector(@:meta("int32") index:Int, @:meta("int32") joint:Int):godot.Vector3;
	/**
		Sets the joint limitation at [param joint] in the bone chain's joint list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1194636955)
	@:hash_compatibility(null)
	@:nativeName("set_joint_limitation")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_joint_limitation(@:meta("int32") index:Int, @:meta("int32") joint:Int, limitation:godot.JointLimitation3D):Void;
	/**
		Returns the joint limitation at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(91665146)
	@:hash_compatibility(null)
	@:nativeName("get_joint_limitation")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_limitation(@:meta("int32") index:Int, @:meta("int32") joint:Int):godot.JointLimitation3D;
	/**
		Sets the joint limitation right axis at [param joint] in the bone chain's joint list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3838967147.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_limitation_right_axis")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_joint_limitation_right_axis(@:meta("int32") index:Int, @:meta("int32") joint:Int, direction:godot.SkeletonModifier3D_SecondaryDirection):Void;
	/**
		Returns the joint limitation right axis at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(623936134)
	@:hash_compatibility(null)
	@:nativeName("get_joint_limitation_right_axis")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_limitation_right_axis(@:meta("int32") index:Int, @:meta("int32") joint:Int):godot.SkeletonModifier3D_SecondaryDirection;
	/**
		Sets the optional joint limitation right axis vector at [param joint] in the bone chain's joint list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2866752138.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_limitation_right_axis_vector")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_joint_limitation_right_axis_vector(@:meta("int32") index:Int, @:meta("int32") joint:Int, vector:godot.Vector3):Void;
	/**
		Returns the joint limitation right axis vector at [param joint] in the bone chain's joint list.
		If [method get_joint_limitation_right_axis] is [constant SkeletonModifier3D.SECONDARY_DIRECTION_NONE], this method returns [code]Vector3(0, 0, 0)[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1592972041)
	@:hash_compatibility(null)
	@:nativeName("get_joint_limitation_right_axis_vector")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_limitation_right_axis_vector(@:meta("int32") index:Int, @:meta("int32") joint:Int):godot.Vector3;
	/**
		Sets the joint limitation rotation offset at [param joint] in the bone chain's joint list.
		Rotation is done in the local space which is constructed by the bone direction (in general parent to child) as the +Y axis and [method get_joint_limitation_right_axis_vector] as the +X axis.
		If the +X and +Y axes are not orthogonal, the +X axis is implicitly modified to make it orthogonal.
		Also, if the length of [method get_joint_limitation_right_axis_vector] is zero, the space is created by rotating the reference pose using the shortest arc that rotates the +Y axis of the reference pose to match the bone direction.
		In here, the reference pose is the bone pose immediately before processing IK.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4188936002.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_limitation_rotation_offset")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_joint_limitation_rotation_offset(@:meta("int32") index:Int, @:meta("int32") joint:Int, offset:godot.Quaternion):Void;
	/**
		Returns the joint limitation rotation offset at [param joint] in the bone chain's joint list.
		Rotation is done in the local space which is constructed by the bone direction (in general parent to child) as the +Y axis and [method get_joint_limitation_right_axis_vector] as the +X axis.
		If the +X and +Y axes are not orthogonal, the +X axis is implicitly modified to make it orthogonal.
		Also, if the length of [method get_joint_limitation_right_axis_vector] is zero, the space is created by rotating the reference pose using the shortest arc that rotates the +Y axis of the reference pose to match the bone direction.
		In here, the reference pose is the bone pose immediately before processing IK.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722473700.)
	@:hash_compatibility(null)
	@:nativeName("get_joint_limitation_rotation_offset")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_limitation_rotation_offset(@:meta("int32") index:Int, @:meta("int32") joint:Int):godot.Quaternion;
}