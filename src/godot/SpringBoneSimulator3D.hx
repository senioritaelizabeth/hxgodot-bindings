/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This [SkeletonModifier3D] can be used to wiggle hair, cloth, and tails. This modifier behaves differently from [PhysicalBoneSimulator3D] as it attempts to return the original pose after modification.
	If you setup [method set_root_bone] and [method set_end_bone], it is treated as one bone chain. Note that it does not support a branched chain like Y-shaped chains.
	When a bone chain is created, an array is generated from the bones that exist in between and listed in the joint list.
	Several properties can be applied to each joint, such as [method set_joint_stiffness], [method set_joint_drag], and [method set_joint_gravity].
	For simplicity, you can set values to all joints at the same time by using a [Curve]. If you want to specify detailed values individually, set [method set_individual_config] to [code]true[/code].
	For physical simulation, [SpringBoneSimulator3D] can have children as self-standing collisions that are not related to [PhysicsServer3D], see also [SpringBoneCollision3D].
	[b]Warning:[/b] A scaled [SpringBoneSimulator3D] will likely not behave as expected. Make sure that the parent [Skeleton3D] and its bones are not scaled.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class SpringBoneSimulator3D extends godot.SkeletonModifier3D {
	public function new();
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
	/**
		Sets the root bone name of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_root_bone_name")
	@:argMeta(0, ":meta"("int32"))
	public function set_root_bone_name(@:meta("int32") index:Int, bone_name:String):Void;
	/**
		Returns the root bone name of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_root_bone_name")
	@:argMeta(0, ":meta"("int32"))
	public function get_root_bone_name(@:meta("int32") index:Int):String;
	/**
		Sets the root bone index of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_root_bone")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_root_bone(@:meta("int32") index:Int, @:meta("int32") bone:Int):Void;
	/**
		Returns the root bone index of the bone chain.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_root_bone")
	@:argMeta(0, ":meta"("int32"))
	public function get_root_bone(@:meta("int32") index:Int):Int;
	/**
		Sets the end bone name of the bone chain.
		[b]Note:[/b] End bone must be the root bone or a child of the root bone. If they are the same, the tail must be extended by [method set_extend_end_bone] to jiggle the bone.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_end_bone_name")
	@:argMeta(0, ":meta"("int32"))
	public function set_end_bone_name(@:meta("int32") index:Int, bone_name:String):Void;
	/**
		Returns the end bone name of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_end_bone_name")
	@:argMeta(0, ":meta"("int32"))
	public function get_end_bone_name(@:meta("int32") index:Int):String;
	/**
		Sets the end bone index of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_end_bone")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_end_bone(@:meta("int32") index:Int, @:meta("int32") bone:Int):Void;
	/**
		Returns the end bone index of the bone chain.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_end_bone")
	@:argMeta(0, ":meta"("int32"))
	public function get_end_bone(@:meta("int32") index:Int):Int;
	/**
		If [param enabled] is [code]true[/code], the end bone is extended to have the tail.
		The extended tail config is allocated to the last element in the joint list.
		In other words, if you set [param enabled] is [code]false[/code], the config of last element in the joint list has no effect in the simulated result.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_extend_end_bone")
	@:argMeta(0, ":meta"("int32"))
	public function set_extend_end_bone(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the end bone is extended to have the tail.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_end_bone_extended")
	@:argMeta(0, ":meta"("int32"))
	public function is_end_bone_extended(@:meta("int32") index:Int):Bool;
	/**
		Sets the end bone tail direction of the bone chain when [method is_end_bone_extended] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(204796492)
	@:hash_compatibility(null)
	@:nativeName("set_end_bone_direction")
	@:argMeta(0, ":meta"("int32"))
	public function set_end_bone_direction(@:meta("int32") index:Int, bone_direction:godot.SpringBoneSimulator3D_BoneDirection):Void;
	/**
		Returns the end bone's tail direction of the bone chain when [method is_end_bone_extended] is [code]true[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2438315700.)
	@:hash_compatibility(null)
	@:nativeName("get_end_bone_direction")
	@:argMeta(0, ":meta"("int32"))
	public function get_end_bone_direction(@:meta("int32") index:Int):godot.SpringBoneSimulator3D_BoneDirection;
	/**
		Sets the end bone tail length of the bone chain when [method is_end_bone_extended] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_end_bone_length")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_end_bone_length(@:meta("int32") index:Int, @:meta("float") length:Float):Void;
	/**
		Returns the end bone's tail length of the bone chain when [method is_end_bone_extended] is [code]true[/code].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_end_bone_length")
	@:argMeta(0, ":meta"("int32"))
	public function get_end_bone_length(@:meta("int32") index:Int):Float;
	/**
		Sets what the center originates from in the bone chain.
		Bone movement is calculated based on the difference in relative distance between center and bone in the previous and next frames.
		For example, if the parent [Skeleton3D] is used as the center, the bones are considered to have not moved if the [Skeleton3D] moves in the world.
		In this case, only a change in the bone pose is considered to be a bone movement.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2551505749.)
	@:hash_compatibility(null)
	@:nativeName("set_center_from")
	@:argMeta(0, ":meta"("int32"))
	public function set_center_from(@:meta("int32") index:Int, center_from:godot.SpringBoneSimulator3D_CenterFrom):Void;
	/**
		Returns what the center originates from in the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2721930813.)
	@:hash_compatibility(null)
	@:nativeName("get_center_from")
	@:argMeta(0, ":meta"("int32"))
	public function get_center_from(@:meta("int32") index:Int):godot.SpringBoneSimulator3D_CenterFrom;
	/**
		Sets the center node path of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2761262315.)
	@:hash_compatibility(null)
	@:nativeName("set_center_node")
	@:argMeta(0, ":meta"("int32"))
	public function set_center_node(@:meta("int32") index:Int, node_path:godot.NodePath):Void;
	/**
		Returns the center node path of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(408788394)
	@:hash_compatibility(null)
	@:nativeName("get_center_node")
	@:argMeta(0, ":meta"("int32"))
	public function get_center_node(@:meta("int32") index:Int):godot.NodePath;
	/**
		Sets the center bone name of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_center_bone_name")
	@:argMeta(0, ":meta"("int32"))
	public function set_center_bone_name(@:meta("int32") index:Int, bone_name:String):Void;
	/**
		Returns the center bone name of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_center_bone_name")
	@:argMeta(0, ":meta"("int32"))
	public function get_center_bone_name(@:meta("int32") index:Int):String;
	/**
		Sets the center bone index of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_center_bone")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_center_bone(@:meta("int32") index:Int, @:meta("int32") bone:Int):Void;
	/**
		Returns the center bone index of the bone chain.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_center_bone")
	@:argMeta(0, ":meta"("int32"))
	public function get_center_bone(@:meta("int32") index:Int):Int;
	/**
		Sets the joint radius of the bone chain. It is used to move and slide with the [SpringBoneCollision3D] in the collision list.
		The value is scaled by [method set_radius_damping_curve] and cached in each joint setting in the joint list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_radius")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_radius(@:meta("int32") index:Int, @:meta("float") radius:Float):Void;
	/**
		Returns the joint radius of the bone chain.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_radius")
	@:argMeta(0, ":meta"("int32"))
	public function get_radius(@:meta("int32") index:Int):Float;
	/**
		Sets the rotation axis of the bone chain. If sets a specific axis, it acts like a hinge joint.
		The value is cached in each joint setting in the joint list.
		[b]Note:[/b] The rotation axis and the forward vector shouldn't be colinear to avoid unintended rotation since [SpringBoneSimulator3D] does not factor in twisting forces.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3534169209.)
	@:hash_compatibility(null)
	@:nativeName("set_rotation_axis")
	@:argMeta(0, ":meta"("int32"))
	public function set_rotation_axis(@:meta("int32") index:Int, axis:godot.SpringBoneSimulator3D_RotationAxis):Void;
	/**
		Returns the rotation axis of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(748837671)
	@:hash_compatibility(null)
	@:nativeName("get_rotation_axis")
	@:argMeta(0, ":meta"("int32"))
	public function get_rotation_axis(@:meta("int32") index:Int):godot.SpringBoneSimulator3D_RotationAxis;
	/**
		Sets the joint radius damping curve of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1447180063)
	@:hash_compatibility(null)
	@:nativeName("set_radius_damping_curve")
	@:argMeta(0, ":meta"("int32"))
	public function set_radius_damping_curve(@:meta("int32") index:Int, curve:godot.Curve):Void;
	/**
		Returns the joint radius damping curve of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(747537754)
	@:hash_compatibility(null)
	@:nativeName("get_radius_damping_curve")
	@:argMeta(0, ":meta"("int32"))
	public function get_radius_damping_curve(@:meta("int32") index:Int):godot.Curve;
	/**
		Sets the stiffness force of the bone chain. The greater the value, the faster it recovers to its initial pose.
		If [param stiffness] is [code]0[/code], the modified pose will not return to the original pose.
		The value is scaled by [method set_stiffness_damping_curve] and cached in each joint setting in the joint list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_stiffness")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_stiffness(@:meta("int32") index:Int, @:meta("float") stiffness:Float):Void;
	/**
		Returns the stiffness force of the bone chain.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_stiffness")
	@:argMeta(0, ":meta"("int32"))
	public function get_stiffness(@:meta("int32") index:Int):Float;
	/**
		Sets the stiffness force damping curve of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1447180063)
	@:hash_compatibility(null)
	@:nativeName("set_stiffness_damping_curve")
	@:argMeta(0, ":meta"("int32"))
	public function set_stiffness_damping_curve(@:meta("int32") index:Int, curve:godot.Curve):Void;
	/**
		Returns the stiffness force damping curve of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(747537754)
	@:hash_compatibility(null)
	@:nativeName("get_stiffness_damping_curve")
	@:argMeta(0, ":meta"("int32"))
	public function get_stiffness_damping_curve(@:meta("int32") index:Int):godot.Curve;
	/**
		Sets the drag force of the bone chain. The greater the value, the more suppressed the wiggling.
		The value is scaled by [method set_drag_damping_curve] and cached in each joint setting in the joint list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_drag")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_drag(@:meta("int32") index:Int, @:meta("float") drag:Float):Void;
	/**
		Returns the drag force damping curve of the bone chain.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_drag")
	@:argMeta(0, ":meta"("int32"))
	public function get_drag(@:meta("int32") index:Int):Float;
	/**
		Sets the drag force damping curve of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1447180063)
	@:hash_compatibility(null)
	@:nativeName("set_drag_damping_curve")
	@:argMeta(0, ":meta"("int32"))
	public function set_drag_damping_curve(@:meta("int32") index:Int, curve:godot.Curve):Void;
	/**
		Returns the drag force damping curve of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(747537754)
	@:hash_compatibility(null)
	@:nativeName("get_drag_damping_curve")
	@:argMeta(0, ":meta"("int32"))
	public function get_drag_damping_curve(@:meta("int32") index:Int):godot.Curve;
	/**
		Sets the gravity amount of the bone chain. This value is not an acceleration, but a constant velocity of movement in [method set_gravity_direction].
		If [param gravity] is not [code]0[/code], the modified pose will not return to the original pose since it is always affected by gravity.
		The value is scaled by [method set_gravity_damping_curve] and cached in each joint setting in the joint list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_gravity")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_gravity(@:meta("int32") index:Int, @:meta("float") gravity:Float):Void;
	/**
		Returns the gravity amount of the bone chain.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_gravity")
	@:argMeta(0, ":meta"("int32"))
	public function get_gravity(@:meta("int32") index:Int):Float;
	/**
		Sets the gravity amount damping curve of the bone chain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1447180063)
	@:hash_compatibility(null)
	@:nativeName("set_gravity_damping_curve")
	@:argMeta(0, ":meta"("int32"))
	public function set_gravity_damping_curve(@:meta("int32") index:Int, curve:godot.Curve):Void;
	/**
		Returns the gravity amount damping curve of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(747537754)
	@:hash_compatibility(null)
	@:nativeName("get_gravity_damping_curve")
	@:argMeta(0, ":meta"("int32"))
	public function get_gravity_damping_curve(@:meta("int32") index:Int):godot.Curve;
	/**
		Sets the gravity direction of the bone chain. This value is internally normalized and then multiplied by [method set_gravity].
		The value is cached in each joint setting in the joint list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1530502735)
	@:hash_compatibility(null)
	@:nativeName("set_gravity_direction")
	@:argMeta(0, ":meta"("int32"))
	public function set_gravity_direction(@:meta("int32") index:Int, gravity_direction:godot.Vector3):Void;
	/**
		Returns the gravity direction of the bone chain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(711720468)
	@:hash_compatibility(null)
	@:nativeName("get_gravity_direction")
	@:argMeta(0, ":meta"("int32"))
	public function get_gravity_direction(@:meta("int32") index:Int):godot.Vector3;
#if use_properties
	public extern inline function set_setting_count(v: Int): Int {
		set_setting_count_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_setting_count")
	@:native("set_setting_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_setting_count_impl(@:meta("int32") count:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_setting_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_setting_count(@:meta("int32") count:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_setting_count")
	public function get_setting_count():Int;
	/**
		Clears all settings.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_settings")
	public function clear_settings():Void;
	/**
		If [param enabled] is [code]true[/code], the config can be edited individually for each joint.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_individual_config")
	@:argMeta(0, ":meta"("int32"))
	public function set_individual_config(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the config can be edited individually for each joint.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_config_individual")
	@:argMeta(0, ":meta"("int32"))
	public function is_config_individual(@:meta("int32") index:Int):Bool;
	/**
		Returns the bone name at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1391810591)
	@:hash_compatibility(null)
	@:nativeName("get_joint_bone_name")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_bone_name(@:meta("int32") index:Int, @:meta("int32") joint:Int):String;
	/**
		Returns the bone index at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_joint_bone")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_bone(@:meta("int32") index:Int, @:meta("int32") joint:Int):Int;
	/**
		Sets the rotation axis at [param joint] in the bone chain's joint list when [method is_config_individual] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4224018032.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_rotation_axis")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_joint_rotation_axis(@:meta("int32") index:Int, @:meta("int32") joint:Int, axis:godot.SpringBoneSimulator3D_RotationAxis):Void;
	/**
		Returns the rotation axis at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2488679199.)
	@:hash_compatibility(null)
	@:nativeName("get_joint_rotation_axis")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_rotation_axis(@:meta("int32") index:Int, @:meta("int32") joint:Int):godot.SpringBoneSimulator3D_RotationAxis;
	/**
		Sets the joint radius at [param joint] in the bone chain's joint list when [method is_config_individual] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_radius")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("float"))
	public function set_joint_radius(@:meta("int32") index:Int, @:meta("int32") joint:Int, @:meta("float") radius:Float):Void;
	/**
		Returns the radius at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("get_joint_radius")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_radius(@:meta("int32") index:Int, @:meta("int32") joint:Int):Float;
	/**
		Sets the stiffness force at [param joint] in the bone chain's joint list when [method is_config_individual] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_stiffness")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("float"))
	public function set_joint_stiffness(@:meta("int32") index:Int, @:meta("int32") joint:Int, @:meta("float") stiffness:Float):Void;
	/**
		Returns the stiffness force at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("get_joint_stiffness")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_stiffness(@:meta("int32") index:Int, @:meta("int32") joint:Int):Float;
	/**
		Sets the drag force at [param joint] in the bone chain's joint list when [method is_config_individual] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_drag")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("float"))
	public function set_joint_drag(@:meta("int32") index:Int, @:meta("int32") joint:Int, @:meta("float") drag:Float):Void;
	/**
		Returns the drag force at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("get_joint_drag")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_drag(@:meta("int32") index:Int, @:meta("int32") joint:Int):Float;
	/**
		Sets the gravity amount at [param joint] in the bone chain's joint list when [method is_config_individual] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_gravity")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("float"))
	public function set_joint_gravity(@:meta("int32") index:Int, @:meta("int32") joint:Int, @:meta("float") gravity:Float):Void;
	/**
		Returns the gravity amount at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("get_joint_gravity")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_gravity(@:meta("int32") index:Int, @:meta("int32") joint:Int):Float;
	/**
		Sets the gravity direction at [param joint] in the bone chain's joint list when [method is_config_individual] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2866752138.)
	@:hash_compatibility(null)
	@:nativeName("set_joint_gravity_direction")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_joint_gravity_direction(@:meta("int32") index:Int, @:meta("int32") joint:Int, gravity_direction:godot.Vector3):Void;
	/**
		Returns the gravity direction at [param joint] in the bone chain's joint list.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1592972041)
	@:hash_compatibility(null)
	@:nativeName("get_joint_gravity_direction")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_joint_gravity_direction(@:meta("int32") index:Int, @:meta("int32") joint:Int):godot.Vector3;
	/**
		Returns the joint count of the bone chain's joint list.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_joint_count")
	@:argMeta(0, ":meta"("int32"))
	public function get_joint_count(@:meta("int32") index:Int):Int;
	/**
		If sets [param enabled] to [code]true[/code], the all child [SpringBoneCollision3D]s are collided and [method set_exclude_collision_path] is enabled as an exclusion list at [param index] in the settings.
		If sets [param enabled] to [code]false[/code], you need to manually register all valid collisions with [method set_collision_path].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_enable_all_child_collisions")
	@:argMeta(0, ":meta"("int32"))
	public function set_enable_all_child_collisions(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the all child [SpringBoneCollision3D]s are contained in the collision list at [param index] in the settings.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("are_all_child_collisions_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function are_all_child_collisions_enabled(@:meta("int32") index:Int):Bool;
	/**
		Sets the node path of the [SpringBoneCollision3D] at [param collision] in the bone chain's exclude collision list when [method are_all_child_collisions_enabled] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(132481804)
	@:hash_compatibility(null)
	@:nativeName("set_exclude_collision_path")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_exclude_collision_path(@:meta("int32") index:Int, @:meta("int32") collision:Int, node_path:godot.NodePath):Void;
	/**
		Returns the node path of the [SpringBoneCollision3D] at [param collision] in the bone chain's exclude collision list when [method are_all_child_collisions_enabled] is [code]true[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(464924783)
	@:hash_compatibility(null)
	@:nativeName("get_exclude_collision_path")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_exclude_collision_path(@:meta("int32") index:Int, @:meta("int32") collision:Int):godot.NodePath;
	/**
		Sets the number of exclude collisions in the exclude collision list at [param index] in the settings when [method are_all_child_collisions_enabled] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_exclude_collision_count")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_exclude_collision_count(@:meta("int32") index:Int, @:meta("int32") count:Int):Void;
	/**
		Returns the exclude collision count of the bone chain's exclude collision list when [method are_all_child_collisions_enabled] is [code]true[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_exclude_collision_count")
	@:argMeta(0, ":meta"("int32"))
	public function get_exclude_collision_count(@:meta("int32") index:Int):Int;
	/**
		Clears all exclude collisions from the collision list at [param index] in the settings when [method are_all_child_collisions_enabled] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("clear_exclude_collisions")
	@:argMeta(0, ":meta"("int32"))
	public function clear_exclude_collisions(@:meta("int32") index:Int):Void;
	/**
		Sets the node path of the [SpringBoneCollision3D] at [param collision] in the bone chain's collision list when [method are_all_child_collisions_enabled] is [code]false[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(132481804)
	@:hash_compatibility(null)
	@:nativeName("set_collision_path")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_collision_path(@:meta("int32") index:Int, @:meta("int32") collision:Int, node_path:godot.NodePath):Void;
	/**
		Returns the node path of the [SpringBoneCollision3D] at [param collision] in the bone chain's collision list when [method are_all_child_collisions_enabled] is [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(464924783)
	@:hash_compatibility(null)
	@:nativeName("get_collision_path")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_collision_path(@:meta("int32") index:Int, @:meta("int32") collision:Int):godot.NodePath;
	/**
		Sets the number of collisions in the collision list at [param index] in the settings when [method are_all_child_collisions_enabled] is [code]false[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_collision_count")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_collision_count(@:meta("int32") index:Int, @:meta("int32") count:Int):Void;
	/**
		Returns the collision count of the bone chain's collision list when [method are_all_child_collisions_enabled] is [code]false[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_collision_count")
	@:argMeta(0, ":meta"("int32"))
	public function get_collision_count(@:meta("int32") index:Int):Int;
	/**
		Clears all collisions from the collision list at [param index] in the settings when [method are_all_child_collisions_enabled] is [code]false[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("clear_collisions")
	@:argMeta(0, ":meta"("int32"))
	public function clear_collisions(@:meta("int32") index:Int):Void;
	/**
		Resets a simulating state with respect to the current bone pose.
		It is useful to prevent the simulation result getting violent. For example, calling this immediately after a call to [method AnimationPlayer.play] without a fading, or within the previous [signal SkeletonModifier3D.modification_processed] signal if it's condition changes significantly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("reset")
	public function reset():Void;
}