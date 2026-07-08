/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	An animation library stores a set of animations accessible through [StringName] keys, for use with [AnimationPlayer] nodes.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AnimationLibrary extends godot.Resource {
	public function new();
	/**
		Adds the [param animation] to the library, accessible by the key [param name].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1811855551)
	@:hash_compatibility(null)
	@:nativeName("add_animation")
	public function add_animation(name:godot.StringName, animation:godot.Animation):godot.Error;
	/**
		Removes the [Animation] with the key [param name].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_animation")
	public function remove_animation(name:godot.StringName):Void;
	/**
		Changes the key of the [Animation] associated with the key [param name] to [param newname].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3740211285.)
	@:hash_compatibility(null)
	@:nativeName("rename_animation")
	public function rename_animation(name:godot.StringName, newname:godot.StringName):Void;
	/**
		Returns [code]true[/code] if the library stores an [Animation] with [param name] as the key.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_animation")
	public function has_animation(name:godot.StringName):Bool;
	/**
		Returns the [Animation] with the key [param name]. If the animation does not exist, [code]null[/code] is returned and an error is logged.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2933122410.)
	@:hash_compatibility(null)
	@:nativeName("get_animation")
	public function get_animation(name:godot.StringName):godot.Animation;
	/**
		Returns the keys for the [Animation]s stored in the library.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_animation_list")
	public function get_animation_list():Array<godot.StringName>;
	/**
		Returns the key count for the [Animation]s stored in the library.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_animation_list_size")
	public function get_animation_list_size():Int;
	/**
		Signal arguments: (anim_name: StringName)
		
		Emitted when an [Animation] is added, under the key [param anim_name].
	**/
	@:signal
	@:nativeName("animation_added")
	@:signal_arg(0, "anim_name", "StringName")
	public var animation_added : godot.Signal;
	/**
		Signal arguments: (anim_name: StringName)
		
		Emitted when an [Animation] stored with the key [param anim_name] is removed.
	**/
	@:signal
	@:nativeName("animation_removed")
	@:signal_arg(0, "anim_name", "StringName")
	public var animation_removed : godot.Signal;
	/**
		Signal arguments: (old_name: StringName, new_name: StringName)
		
		Emitted when the key for an [Animation] is changed, from [param old_name] to [param new_name].
	**/
	@:signal
	@:nativeName("animation_renamed")
	@:signal_arg(0, "old_name", "StringName")
	@:signal_arg(1, "new_name", "StringName")
	public var animation_renamed : godot.Signal;
	/**
		Signal arguments: (anim_name: StringName)
		
		Emitted when there's a change in one of the animations, e.g. tracks are added, moved or have changed paths. [param anim_name] is the key of the animation that was changed.
		See also [signal Resource.changed], which this acts as a relay for.
	**/
	@:signal
	@:nativeName("animation_changed")
	@:signal_arg(0, "anim_name", "StringName")
	public var animation_changed : godot.Signal;
}