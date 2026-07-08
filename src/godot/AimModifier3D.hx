/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is a simple version of [LookAtModifier3D] that only allows bone to the reference without advanced options such as angle limitation or time-based interpolation.
	The feature is simplified, but instead it is implemented with smooth tracking without euler, see [method set_use_euler].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class AimModifier3D extends godot.BoneConstraint3D {
	public function new();
#if use_properties
	/**
		The number of settings in the modifier.
	**/
	@:index(null)
	@:getter("get_setting_count")
	@:setter("set_setting_count")
	public var setting_count(get, set) : Int;
#else

	/**
		The number of settings in the modifier.
	**/
	@:index(null)
	@:getter("get_setting_count")
	@:setter("set_setting_count")
	public var setting_count : Int;
#end
	/**
		Sets the forward axis of the bone.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2496831085.)
	@:hash_compatibility(null)
	@:nativeName("set_forward_axis")
	@:argMeta(0, ":meta"("int32"))
	public function set_forward_axis(@:meta("int32") index:Int, axis:godot.SkeletonModifier3D_BoneAxis):Void;
	/**
		Returns the forward axis of the bone.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3949866735.)
	@:hash_compatibility(null)
	@:nativeName("get_forward_axis")
	@:argMeta(0, ":meta"("int32"))
	public function get_forward_axis(@:meta("int32") index:Int):godot.SkeletonModifier3D_BoneAxis;
	/**
		If sets [param enabled] to [code]true[/code], it provides rotation with using euler.
		If sets [param enabled] to [code]false[/code], it provides rotation with using rotation by arc generated from the forward axis vector and the vector toward the reference.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_use_euler")
	@:argMeta(0, ":meta"("int32"))
	public function set_use_euler(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if it provides rotation with using euler.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_using_euler")
	@:argMeta(0, ":meta"("int32"))
	public function is_using_euler(@:meta("int32") index:Int):Bool;
	/**
		Sets the axis of the first rotation. It is enabled only if [method is_using_euler] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(776736805)
	@:hash_compatibility(null)
	@:nativeName("set_primary_rotation_axis")
	@:argMeta(0, ":meta"("int32"))
	public function set_primary_rotation_axis(@:meta("int32") index:Int, axis:godot.Vector3_Axis):Void;
	/**
		Returns the axis of the first rotation. It is enabled only if [method is_using_euler] is [code]true[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4131134770.)
	@:hash_compatibility(null)
	@:nativeName("get_primary_rotation_axis")
	@:argMeta(0, ":meta"("int32"))
	public function get_primary_rotation_axis(@:meta("int32") index:Int):godot.Vector3_Axis;
	/**
		If sets [param enabled] to [code]true[/code], it provides rotation by two axes. It is enabled only if [method is_using_euler] is [code]true[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_use_secondary_rotation")
	@:argMeta(0, ":meta"("int32"))
	public function set_use_secondary_rotation(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if it provides rotation by two axes. It is enabled only if [method is_using_euler] is [code]true[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_using_secondary_rotation")
	@:argMeta(0, ":meta"("int32"))
	public function is_using_secondary_rotation(@:meta("int32") index:Int):Bool;
	/**
		Sets relative option in the setting at [param index] to [param enabled].
		If sets [param enabled] to [code]true[/code], the rotation is applied relative to the pose.
		If sets [param enabled] to [code]false[/code], the rotation is applied relative to the rest. It means to replace the current pose with the [AimModifier3D]'s result.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_relative")
	@:argMeta(0, ":meta"("int32"))
	public function set_relative(@:meta("int32") index:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the relative option is enabled in the setting at [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_relative")
	@:argMeta(0, ":meta"("int32"))
	public function is_relative(@:meta("int32") index:Int):Bool;
}