/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[VisibleOnScreenNotifier2D] represents a rectangular region of 2D space. When any part of this region becomes visible on screen or in a viewport, it will emit a [signal screen_entered] signal, and likewise it will emit a [signal screen_exited] signal when no part of it remains visible.
	If you want a node to be enabled automatically when this region is visible on screen, use [VisibleOnScreenEnabler2D].
	[b]Note:[/b] [VisibleOnScreenNotifier2D] uses the render culling code to determine whether it's visible on screen, so it won't function unless [member CanvasItem.visible] is set to [code]true[/code].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class VisibleOnScreenNotifier2D extends godot.Node2D {
	public function new();
#if use_properties
	/**
		The VisibleOnScreenNotifier2D's bounding rectangle.
	**/
	@:index(null)
	@:getter("get_rect")
	@:setter("set_rect")
	@:reassignOnSubfieldEdit(set_rect_impl)
	public var rect(get, set) : godot.Rect2;
#else

	/**
		The VisibleOnScreenNotifier2D's bounding rectangle.
	**/
	@:index(null)
	@:getter("get_rect")
	@:setter("set_rect")
	public var rect : godot.Rect2;
#end
#if use_properties
	/**
		If [code]true[/code], shows the rectangle area of [member rect] in the editor with a translucent magenta fill. Unlike changing the visibility of the VisibleOnScreenNotifier2D, this does not affect the screen culling detection.
	**/
	@:index(null)
	@:getter("is_showing_rect")
	@:setter("set_show_rect")
	public var show_rect(get, set) : Bool;
#else

	/**
		If [code]true[/code], shows the rectangle area of [member rect] in the editor with a translucent magenta fill. Unlike changing the visibility of the VisibleOnScreenNotifier2D, this does not affect the screen culling detection.
	**/
	@:index(null)
	@:getter("is_showing_rect")
	@:setter("set_show_rect")
	public var show_rect : Bool;
#end
#if use_properties
	public extern inline function set_rect(v: godot.Rect2): godot.Rect2 {
		set_rect_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2046264180)
	@:hash_compatibility(null)
	@:nativeName("set_rect")
	@:native("set_rect")
	public function set_rect_impl(rect:godot.Rect2):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2046264180)
	@:hash_compatibility(null)
	@:nativeName("set_rect")
	public function set_rect(rect:godot.Rect2):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1639390495)
	@:hash_compatibility(null)
	@:nativeName("get_rect")
	public function get_rect():godot.Rect2;
#if use_properties
	public extern inline function set_show_rect(v: Bool): Bool {
		set_show_rect_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_show_rect")
	@:native("set_show_rect")
	public function set_show_rect_impl(show_rect:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_show_rect")
	public function set_show_rect(show_rect:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_showing_rect")
	@:native("is_showing_rect")
	public function get_show_rect():Bool;
	/**
		If [code]true[/code], the bounding rectangle is on the screen.
		[b]Note:[/b] It takes one frame for the [VisibleOnScreenNotifier2D]'s visibility to be determined once added to the scene tree, so this method will always return [code]false[/code] right after it is instantiated, before the draw pass.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_on_screen")
	public function is_on_screen():Bool;
	/**
		Emitted when the VisibleOnScreenNotifier2D enters the screen.
	**/
	@:signal
	@:nativeName("screen_entered")
	public var screen_entered : godot.Signal;
	/**
		Emitted when the VisibleOnScreenNotifier2D exits the screen.
	**/
	@:signal
	@:nativeName("screen_exited")
	public var screen_exited : godot.Signal;
}