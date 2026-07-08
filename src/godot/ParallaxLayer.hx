/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A ParallaxLayer must be the child of a [ParallaxBackground] node. Each ParallaxLayer can be set to move at different speeds relative to the camera movement or the [member ParallaxBackground.scroll_offset] value.
	This node's children will be affected by its scroll offset.
	[b]Note:[/b] Any changes to this node's position and scale made after it enters the scene will be ignored.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class ParallaxLayer extends godot.Node2D {
	public function new();
#if use_properties
	/**
		Multiplies the ParallaxLayer's motion. If an axis is set to [code]0[/code], it will not scroll.
	**/
	@:index(null)
	@:getter("get_motion_scale")
	@:setter("set_motion_scale")
	@:reassignOnSubfieldEdit(set_motion_scale_impl, x, y)
	public var motion_scale(get, set) : godot.Vector2;
#else

	/**
		Multiplies the ParallaxLayer's motion. If an axis is set to [code]0[/code], it will not scroll.
	**/
	@:index(null)
	@:getter("get_motion_scale")
	@:setter("set_motion_scale")
	public var motion_scale : godot.Vector2;
#end
#if use_properties
	/**
		The ParallaxLayer's offset relative to the parent ParallaxBackground's [member ParallaxBackground.scroll_offset].
	**/
	@:index(null)
	@:getter("get_motion_offset")
	@:setter("set_motion_offset")
	@:reassignOnSubfieldEdit(set_motion_offset_impl, x, y)
	public var motion_offset(get, set) : godot.Vector2;
#else

	/**
		The ParallaxLayer's offset relative to the parent ParallaxBackground's [member ParallaxBackground.scroll_offset].
	**/
	@:index(null)
	@:getter("get_motion_offset")
	@:setter("set_motion_offset")
	public var motion_offset : godot.Vector2;
#end
#if use_properties
	/**
		The interval, in pixels, at which the [ParallaxLayer] is drawn repeatedly. Useful for creating an infinitely scrolling background. If an axis is set to [code]0[/code], the [ParallaxLayer] will be drawn only once along that direction.
		[b]Note:[/b] If you want the repetition to pixel-perfect match a [Texture2D] displayed by a child node, you should account for any scale applied to the texture when defining this interval. For example, if you use a child [Sprite2D] scaled to [code]0.5[/code] to display a 600x600 texture, and want this sprite to be repeated continuously horizontally, you should set the mirroring to [code]Vector2(300, 0)[/code].
		[b]Note:[/b] If the length of the viewport axis is bigger than twice the repeated axis size, it will not repeat infinitely, as the parallax layer only draws 2 instances of the layer at any given time. The visibility window is calculated from the parent [ParallaxBackground]'s position, not the layer's own position. So, if you use mirroring, [b]do not[/b] change the [ParallaxLayer] position relative to its parent. Instead, if you need to adjust the background's position, set the [member CanvasLayer.offset] property in the parent [ParallaxBackground].
		[b]Note:[/b] Despite the name, the layer will not be mirrored, it will only be repeated.
	**/
	@:index(null)
	@:getter("get_mirroring")
	@:setter("set_mirroring")
	@:reassignOnSubfieldEdit(set_motion_mirroring_impl, x, y)
	public var motion_mirroring(get, set) : godot.Vector2;
#else

	/**
		The interval, in pixels, at which the [ParallaxLayer] is drawn repeatedly. Useful for creating an infinitely scrolling background. If an axis is set to [code]0[/code], the [ParallaxLayer] will be drawn only once along that direction.
		[b]Note:[/b] If you want the repetition to pixel-perfect match a [Texture2D] displayed by a child node, you should account for any scale applied to the texture when defining this interval. For example, if you use a child [Sprite2D] scaled to [code]0.5[/code] to display a 600x600 texture, and want this sprite to be repeated continuously horizontally, you should set the mirroring to [code]Vector2(300, 0)[/code].
		[b]Note:[/b] If the length of the viewport axis is bigger than twice the repeated axis size, it will not repeat infinitely, as the parallax layer only draws 2 instances of the layer at any given time. The visibility window is calculated from the parent [ParallaxBackground]'s position, not the layer's own position. So, if you use mirroring, [b]do not[/b] change the [ParallaxLayer] position relative to its parent. Instead, if you need to adjust the background's position, set the [member CanvasLayer.offset] property in the parent [ParallaxBackground].
		[b]Note:[/b] Despite the name, the layer will not be mirrored, it will only be repeated.
	**/
	@:index(null)
	@:getter("get_mirroring")
	@:setter("set_mirroring")
	public var motion_mirroring : godot.Vector2;
#end
#if use_properties
	public extern inline function set_motion_scale(v: godot.Vector2): godot.Vector2 {
		set_motion_scale_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_motion_scale")
	@:native("set_motion_scale")
	public function set_motion_scale_impl(scale:godot.Vector2):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_motion_scale")
	public function set_motion_scale(scale:godot.Vector2):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("get_motion_scale")
	public function get_motion_scale():godot.Vector2;
#if use_properties
	public extern inline function set_motion_offset(v: godot.Vector2): godot.Vector2 {
		set_motion_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_motion_offset")
	@:native("set_motion_offset")
	public function set_motion_offset_impl(offset:godot.Vector2):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_motion_offset")
	public function set_motion_offset(offset:godot.Vector2):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("get_motion_offset")
	public function get_motion_offset():godot.Vector2;
#if use_properties
	public extern inline function set_motion_mirroring(v: godot.Vector2): godot.Vector2 {
		set_motion_mirroring_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_mirroring")
	@:native("set_motion_mirroring")
	public function set_motion_mirroring_impl(mirror:godot.Vector2):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(743155724)
	@:hash_compatibility(null)
	@:nativeName("set_mirroring")
	@:native("set_mirroring")
	public function set_motion_mirroring(mirror:godot.Vector2):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("get_mirroring")
	@:native("get_mirroring")
	public function get_motion_mirroring():godot.Vector2;
}