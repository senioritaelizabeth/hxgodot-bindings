/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base class for all GUI containers. A [Container] automatically arranges its child controls in a certain way. This class can be inherited to make custom container types.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class Container extends godot.Control {
	public function new();
	/**
		Notification just before children are going to be sorted, in case there's something to process beforehand.
	**/
	public static var NOTIFICATION_PRE_SORT_CHILDREN : Int;
	/**
		Notification for when sorting the children, it must be obeyed immediately.
	**/
	public static var NOTIFICATION_SORT_CHILDREN : Int;
#if use_properties
	/**
		If [code]true[/code], this container is marked as a region for accessibility. Use [member Control.accessibility_name] to give the region a descriptive name. Screen readers can navigate between regions using landmark navigation.
	**/
	@:index(null)
	@:getter("is_accessibility_region")
	@:setter("set_accessibility_region")
	public var accessibility_region(get, set) : Bool;
#else

	/**
		If [code]true[/code], this container is marked as a region for accessibility. Use [member Control.accessibility_name] to give the region a descriptive name. Screen readers can navigate between regions using landmark navigation.
	**/
	@:index(null)
	@:getter("is_accessibility_region")
	@:setter("set_accessibility_region")
	public var accessibility_region : Bool;
#end
	/**
		Implement to return a list of allowed horizontal [enum Control.SizeFlags] for child nodes. This doesn't technically prevent the usages of any other size flags, if your implementation requires that. This only limits the options available to the user in the Inspector dock.
		[b]Note:[/b] Having no size flags is equal to having [constant Control.SIZE_SHRINK_BEGIN]. As such, this value is always implicitly allowed.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("_get_allowed_size_flags_horizontal")
	public function _get_allowed_size_flags_horizontal():godot.PackedInt32Array;
	/**
		Implement to return a list of allowed vertical [enum Control.SizeFlags] for child nodes. This doesn't technically prevent the usages of any other size flags, if your implementation requires that. This only limits the options available to the user in the Inspector dock.
		[b]Note:[/b] Having no size flags is equal to having [constant Control.SIZE_SHRINK_BEGIN]. As such, this value is always implicitly allowed.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("_get_allowed_size_flags_vertical")
	public function _get_allowed_size_flags_vertical():godot.PackedInt32Array;
	/**
		Queue resort of the contained children. This is called automatically anyway, but can be called upon request.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("queue_sort")
	public function queue_sort():Void;
	/**
		Fit a child control in a given rect. This is mainly a helper for creating custom container classes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1993438598)
	@:hash_compatibility(null)
	@:nativeName("fit_child_in_rect")
	@:argMeta(0, ":meta"("required"))
	public function fit_child_in_rect(@:meta("required") child:godot.Control, rect:godot.Rect2):Void;
#if use_properties
	public extern inline function set_accessibility_region(v: Bool): Bool {
		set_accessibility_region_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_accessibility_region")
	@:native("set_accessibility_region")
	public function set_accessibility_region_impl(region:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_accessibility_region")
	public function set_accessibility_region(region:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_accessibility_region")
	@:native("is_accessibility_region")
	public function get_accessibility_region():Bool;
	/**
		Emitted when children are going to be sorted.
	**/
	@:signal
	@:nativeName("pre_sort_children")
	public var pre_sort_children : godot.Signal;
	/**
		Emitted when sorting the children is needed.
	**/
	@:signal
	@:nativeName("sort_children")
	public var sort_children : godot.Signal;
}