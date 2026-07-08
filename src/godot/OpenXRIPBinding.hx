/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This binding resource binds an [OpenXRAction] to an input or output. As most controllers have left hand and right versions that are handled by the same interaction profile we can specify multiple bindings. For instance an action "Fire" could be bound to both "/user/hand/left/input/trigger" and "/user/hand/right/input/trigger". This would require two binding entries.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRIPBinding extends godot.Resource {
	public function new();
#if use_properties
	/**
		[OpenXRAction] that is bound to [member binding_path].
	**/
	@:index(null)
	@:getter("get_action")
	@:setter("set_action")
	public var action(get, set) : godot.OpenXRAction;
#else

	/**
		[OpenXRAction] that is bound to [member binding_path].
	**/
	@:index(null)
	@:getter("get_action")
	@:setter("set_action")
	public var action : godot.OpenXRAction;
#end
#if use_properties
	/**
		Binding path that defines the input or output bound to [member action].
		[b]Note:[/b] Binding paths are suggestions, an XR runtime may choose to bind the action to a different input or output emulating this input or output.
	**/
	@:index(null)
	@:getter("get_binding_path")
	@:setter("set_binding_path")
	@:reassignOnSubfieldEdit(set_binding_path_impl)
	public var binding_path(get, set) : String;
#else

	/**
		Binding path that defines the input or output bound to [member action].
		[b]Note:[/b] Binding paths are suggestions, an XR runtime may choose to bind the action to a different input or output emulating this input or output.
	**/
	@:index(null)
	@:getter("get_binding_path")
	@:setter("set_binding_path")
	public var binding_path : String;
#end
#if !use_properties
	/**
		Binding modifiers for this binding.
	**/
	@:index(null)
	@:getter("get_binding_modifiers")
	@:setter("set_binding_modifiers")
	public var binding_modifiers : godot.OpenXRActionBindingModifier;
#end
#if use_properties
	/**
		Paths that define the inputs or outputs bound on the device.
	**/
	@:index(null)
	@:getter("get_paths")
	@:setter("set_paths")
	@:reassignOnSubfieldEdit(set_paths_impl)
	public var paths(get, set) : godot.PackedStringArray;
#else

	/**
		Paths that define the inputs or outputs bound on the device.
	**/
	@:index(null)
	@:getter("get_paths")
	@:setter("set_paths")
	public var paths : godot.PackedStringArray;
#end
#if use_properties
	public extern inline function set_action(v: godot.OpenXRAction): godot.OpenXRAction {
		set_action_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(349361333)
	@:hash_compatibility(null)
	@:nativeName("set_action")
	@:native("set_action")
	public function set_action_impl(action:godot.OpenXRAction):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(349361333)
	@:hash_compatibility(null)
	@:nativeName("set_action")
	public function set_action(action:godot.OpenXRAction):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4072409085.)
	@:hash_compatibility(null)
	@:nativeName("get_action")
	public function get_action():godot.OpenXRAction;
#if use_properties
	public extern inline function set_binding_path(v: String): String {
		set_binding_path_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_binding_path")
	@:native("set_binding_path")
	public function set_binding_path_impl(binding_path:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_binding_path")
	public function set_binding_path(binding_path:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_binding_path")
	public function get_binding_path():String;
	/**
		Get the number of binding modifiers for this binding.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_binding_modifier_count")
	public function get_binding_modifier_count():Int;
	/**
		Get the [OpenXRBindingModifier] at this index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3538296211.)
	@:hash_compatibility(null)
	@:nativeName("get_binding_modifier")
	@:argMeta(0, ":meta"("int32"))
	public function get_binding_modifier(@:meta("int32") index:Int):godot.OpenXRActionBindingModifier;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_binding_modifiers")
	public function set_binding_modifiers(binding_modifiers:GodotArray):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_binding_modifiers")
	public function get_binding_modifiers():GodotArray;
#if use_properties
	public extern inline function set_paths(v: godot.PackedStringArray): godot.PackedStringArray {
		set_paths_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4015028928.)
	@:hash_compatibility(null)
	@:nativeName("set_paths")
	@:native("set_paths")
	public function set_paths_impl(paths:godot.PackedStringArray):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4015028928.)
	@:hash_compatibility(null)
	@:nativeName("set_paths")
	public function set_paths(paths:godot.PackedStringArray):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_paths")
	public function get_paths():godot.PackedStringArray;
	/**
		Get the number of input/output paths in this binding.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_path_count")
	public function get_path_count():Int;
	/**
		Returns [code]true[/code] if this input/output path is part of this binding.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("has_path")
	public function has_path(path:String):Bool;
	/**
		Add an input/output path to this binding.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("add_path")
	public function add_path(path:String):Void;
	/**
		Removes this input/output path from this binding.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("remove_path")
	public function remove_path(path:String):Void;
}