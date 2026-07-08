/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A collision can be a child of [SpringBoneSimulator3D]. If it is not a child of [SpringBoneSimulator3D], it has no effect.
	The colliding and sliding are done in the [SpringBoneSimulator3D]'s modification process in order of its collision list which is set by [method SpringBoneSimulator3D.set_collision_path]. If [method SpringBoneSimulator3D.are_all_child_collisions_enabled] is [code]true[/code], the order matches [SceneTree].
	If [member bone] is set, it synchronizes with the bone pose of the ancestor [Skeleton3D], which is done in before the [SpringBoneSimulator3D]'s modification process as the pre-process.
	[b]Warning:[/b] A scaled [SpringBoneCollision3D] will likely not behave as expected. Make sure that the parent [Skeleton3D] and its bones are not scaled.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class SpringBoneCollision3D extends godot.Node3D {
	public function new();
#if !use_properties
	/**
		The name of the attached bone.
	**/
	@:index(null)
	@:getter("get_bone_name")
	@:setter("set_bone_name")
	public var bone_name : godot.StringName;
#end
#if use_properties
	/**
		The index of the attached bone.
	**/
	@:index(null)
	@:getter("get_bone")
	@:setter("set_bone")
	public var bone(get, set) : Int;
#else

	/**
		The index of the attached bone.
	**/
	@:index(null)
	@:getter("get_bone")
	@:setter("set_bone")
	public var bone : Int;
#end
#if use_properties
	/**
		The offset of the position from [Skeleton3D]'s [member bone] pose position.
	**/
	@:index(null)
	@:getter("get_position_offset")
	@:setter("set_position_offset")
	@:reassignOnSubfieldEdit(set_position_offset_impl, x, y, z)
	public var position_offset(get, set) : godot.Vector3;
#else

	/**
		The offset of the position from [Skeleton3D]'s [member bone] pose position.
	**/
	@:index(null)
	@:getter("get_position_offset")
	@:setter("set_position_offset")
	public var position_offset : godot.Vector3;
#end
#if use_properties
	/**
		The offset of the rotation from [Skeleton3D]'s [member bone] pose rotation.
	**/
	@:index(null)
	@:getter("get_rotation_offset")
	@:setter("set_rotation_offset")
	@:reassignOnSubfieldEdit(set_rotation_offset_impl, x, y, z, w)
	public var rotation_offset(get, set) : godot.Quaternion;
#else

	/**
		The offset of the rotation from [Skeleton3D]'s [member bone] pose rotation.
	**/
	@:index(null)
	@:getter("get_rotation_offset")
	@:setter("set_rotation_offset")
	public var rotation_offset : godot.Quaternion;
#end
	/**
		Get parent [Skeleton3D] node of the parent [SpringBoneSimulator3D] if found.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1488626673)
	@:hash_compatibility(null)
	@:nativeName("get_skeleton")
	public function get_skeleton():godot.Skeleton3D;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_bone_name")
	public function set_bone_name(bone_name:String):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_bone_name")
	public function get_bone_name():String;
#if use_properties
	public extern inline function set_bone(v: Int): Int {
		set_bone_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_bone")
	@:native("set_bone")
	@:argMeta(0, ":meta"("int32"))
	public function set_bone_impl(@:meta("int32") bone:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_bone")
	@:argMeta(0, ":meta"("int32"))
	public function set_bone(@:meta("int32") bone:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_bone")
	public function get_bone():Int;
#if use_properties
	public extern inline function set_position_offset(v: godot.Vector3): godot.Vector3 {
		set_position_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_position_offset")
	@:native("set_position_offset")
	public function set_position_offset_impl(offset:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_position_offset")
	public function set_position_offset(offset:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_position_offset")
	public function get_position_offset():godot.Vector3;
#if use_properties
	public extern inline function set_rotation_offset(v: godot.Quaternion): godot.Quaternion {
		set_rotation_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1727505552)
	@:hash_compatibility(null)
	@:nativeName("set_rotation_offset")
	@:native("set_rotation_offset")
	public function set_rotation_offset_impl(offset:godot.Quaternion):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1727505552)
	@:hash_compatibility(null)
	@:nativeName("set_rotation_offset")
	public function set_rotation_offset(offset:godot.Quaternion):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1222331677)
	@:hash_compatibility(null)
	@:nativeName("get_rotation_offset")
	public function get_rotation_offset():godot.Quaternion;
}