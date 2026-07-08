/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base class of [SkeletonModifier3D]s that has some joint lists and applies inverse kinematics. This class has some structs, enums, and helper methods which are useful to solve inverse kinematics.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(true) extern class IKModifier3D extends godot.SkeletonModifier3D {
	public function new();
#if use_properties
	/**
		If [code]true[/code], the solver retrieves the bone axis from the bone pose every frame.
		If [code]false[/code], the solver retrieves the bone axis from the bone rest and caches it, which increases performance slightly, but position changes in the bone pose made before processing this [IKModifier3D] are ignored.
	**/
	@:index(null)
	@:getter("are_bone_axes_mutable")
	@:setter("set_mutable_bone_axes")
	public var mutable_bone_axes(get, set) : Bool;
#else

	/**
		If [code]true[/code], the solver retrieves the bone axis from the bone pose every frame.
		If [code]false[/code], the solver retrieves the bone axis from the bone rest and caches it, which increases performance slightly, but position changes in the bone pose made before processing this [IKModifier3D] are ignored.
	**/
	@:index(null)
	@:getter("are_bone_axes_mutable")
	@:setter("set_mutable_bone_axes")
	public var mutable_bone_axes : Bool;
#end
	/**
		Sets the number of settings.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_setting_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_setting_count(@:meta("int32") count:Int):Void;
	/**
		Returns the number of settings.
	**/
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
#if use_properties
	public extern inline function set_mutable_bone_axes(v: Bool): Bool {
		set_mutable_bone_axes_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_mutable_bone_axes")
	@:native("set_mutable_bone_axes")
	public function set_mutable_bone_axes_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_mutable_bone_axes")
	public function set_mutable_bone_axes(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("are_bone_axes_mutable")
	@:native("are_bone_axes_mutable")
	public function get_mutable_bone_axes():Bool;
	/**
		Resets a state with respect to the current bone pose.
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