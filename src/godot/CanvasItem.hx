/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Abstract base class for everything in 2D space. Canvas items are laid out in a tree; children inherit and extend their parent's transform. [CanvasItem] is extended by [Control] for GUI-related nodes, and by [Node2D] for 2D game objects.
	Any [CanvasItem] can draw. For this, [method queue_redraw] is called by the engine, then [constant NOTIFICATION_DRAW] will be received on idle time to request a redraw. Because of this, canvas items don't need to be redrawn on every frame, improving the performance significantly. Several functions for drawing on the [CanvasItem] are provided (see [code]draw_*[/code] functions). However, they can only be used inside [method _draw], its corresponding [method Object._notification] or methods connected to the [signal draw] signal.
	Canvas items are drawn in tree order on their canvas layer. By default, children are on top of their parents, so a root [CanvasItem] will be drawn behind everything. This behavior can be changed on a per-item basis.
	A [CanvasItem] can be hidden, which will also hide its children. By adjusting various other properties of a [CanvasItem], you can also modulate its color (via [member modulate] or [member self_modulate]), change its Z-index, blend mode, and more.
	Note that properties like transform, modulation, and visibility are only propagated to [i]direct[/i] [CanvasItem] child nodes. If there is a non-[CanvasItem] node in between, like [Node] or [AnimationPlayer], the [CanvasItem] nodes below will have an independent position and [member modulate] chain. See also [member top_level].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(true) extern class CanvasItem extends godot.Node {
	public function new();
	/**
		Notification received when this node's global transform changes, if [method is_transform_notification_enabled] is [code]true[/code]. See also [method set_notify_transform] and [method get_transform].
		[b]Note:[/b] Many canvas items such as [Camera2D] or [CollisionObject2D] automatically enable this in order to function correctly.
	**/
	public static var NOTIFICATION_TRANSFORM_CHANGED : Int;
	/**
		Notification received when this node's transform changes, if [method is_local_transform_notification_enabled] is [code]true[/code]. This is not received when a parent [Node2D]'s transform changes. See also [method set_notify_local_transform].
		[b]Note:[/b] Many canvas items such as [Camera2D] or [CollisionShape2D] automatically enable this in order to function correctly.
	**/
	public static var NOTIFICATION_LOCAL_TRANSFORM_CHANGED : Int;
	/**
		The [CanvasItem] is requested to draw (see [method _draw]).
	**/
	public static var NOTIFICATION_DRAW : Int;
	/**
		Notification received when this node's visibility changes (see [member visible] and [method is_visible_in_tree]).
		This notification is received [i]before[/i] the related [signal visibility_changed] signal.
	**/
	public static var NOTIFICATION_VISIBILITY_CHANGED : Int;
	/**
		The [CanvasItem] has entered the canvas.
	**/
	public static var NOTIFICATION_ENTER_CANVAS : Int;
	/**
		The [CanvasItem] has exited the canvas.
		This notification is sent in reversed order.
	**/
	public static var NOTIFICATION_EXIT_CANVAS : Int;
	/**
		Notification received when this [CanvasItem] is registered to a new [World2D] (see [method get_world_2d]).
	**/
	public static var NOTIFICATION_WORLD_2D_CHANGED : Int;
#if use_properties
	/**
		If [code]true[/code], this [CanvasItem] may be drawn. Whether this [CanvasItem] is actually drawn depends on the visibility of all of its [CanvasItem] ancestors. In other words: this [CanvasItem] will be drawn when [method is_visible_in_tree] returns [code]true[/code] and all [CanvasItem] ancestors share at least one [member visibility_layer] with this [CanvasItem].
		[b]Note:[/b] For controls that inherit [Popup], the correct way to make them visible is to call one of the multiple [code]popup*()[/code] functions instead.
	**/
	@:index(null)
	@:getter("is_visible")
	@:setter("set_visible")
	public var visible(get, set) : Bool;
#else

	/**
		If [code]true[/code], this [CanvasItem] may be drawn. Whether this [CanvasItem] is actually drawn depends on the visibility of all of its [CanvasItem] ancestors. In other words: this [CanvasItem] will be drawn when [method is_visible_in_tree] returns [code]true[/code] and all [CanvasItem] ancestors share at least one [member visibility_layer] with this [CanvasItem].
		[b]Note:[/b] For controls that inherit [Popup], the correct way to make them visible is to call one of the multiple [code]popup*()[/code] functions instead.
	**/
	@:index(null)
	@:getter("is_visible")
	@:setter("set_visible")
	public var visible : Bool;
#end
#if use_properties
	/**
		The color applied to this [CanvasItem]. This property does affect child [CanvasItem]s, unlike [member self_modulate] which only affects the node itself.
	**/
	@:index(null)
	@:getter("get_modulate")
	@:setter("set_modulate")
	@:reassignOnSubfieldEdit(set_modulate_impl)
	public var modulate(get, set) : godot.Color;
#else

	/**
		The color applied to this [CanvasItem]. This property does affect child [CanvasItem]s, unlike [member self_modulate] which only affects the node itself.
	**/
	@:index(null)
	@:getter("get_modulate")
	@:setter("set_modulate")
	public var modulate : godot.Color;
#end
#if use_properties
	/**
		The color applied to this [CanvasItem]. This property does [b]not[/b] affect child [CanvasItem]s, unlike [member modulate] which affects both the node itself and its children.
		[b]Note:[/b] Internal children are also not affected by this property (see the [code]include_internal[/code] parameter in [method Node.add_child]). For built-in nodes this includes sliders in [ColorPicker], and the tab bar in [TabContainer].
	**/
	@:index(null)
	@:getter("get_self_modulate")
	@:setter("set_self_modulate")
	@:reassignOnSubfieldEdit(set_self_modulate_impl)
	public var self_modulate(get, set) : godot.Color;
#else

	/**
		The color applied to this [CanvasItem]. This property does [b]not[/b] affect child [CanvasItem]s, unlike [member modulate] which affects both the node itself and its children.
		[b]Note:[/b] Internal children are also not affected by this property (see the [code]include_internal[/code] parameter in [method Node.add_child]). For built-in nodes this includes sliders in [ColorPicker], and the tab bar in [TabContainer].
	**/
	@:index(null)
	@:getter("get_self_modulate")
	@:setter("set_self_modulate")
	public var self_modulate : godot.Color;
#end
#if use_properties
	/**
		If [code]true[/code], this node draws behind its parent.
	**/
	@:index(null)
	@:getter("is_draw_behind_parent_enabled")
	@:setter("set_draw_behind_parent")
	public var show_behind_parent(get, set) : Bool;
#else

	/**
		If [code]true[/code], this node draws behind its parent.
	**/
	@:index(null)
	@:getter("is_draw_behind_parent_enabled")
	@:setter("set_draw_behind_parent")
	public var show_behind_parent : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], this [CanvasItem] will [i]not[/i] inherit its transform from parent [CanvasItem]s. Its draw order will also be changed to make it draw on top of other [CanvasItem]s that do not have [member top_level] set to [code]true[/code]. The [CanvasItem] will effectively act as if it was placed as a child of a bare [Node].
	**/
	@:index(null)
	@:getter("is_set_as_top_level")
	@:setter("set_as_top_level")
	public var top_level(get, set) : Bool;
#else

	/**
		If [code]true[/code], this [CanvasItem] will [i]not[/i] inherit its transform from parent [CanvasItem]s. Its draw order will also be changed to make it draw on top of other [CanvasItem]s that do not have [member top_level] set to [code]true[/code]. The [CanvasItem] will effectively act as if it was placed as a child of a bare [Node].
	**/
	@:index(null)
	@:getter("is_set_as_top_level")
	@:setter("set_as_top_level")
	public var top_level : Bool;
#end
#if !use_properties
	/**
		The mode in which this node clips its children, acting as a mask.
		[b]Note:[/b] Clipping nodes cannot be nested or placed within a [CanvasGroup]. If an ancestor of this node clips its children or is a [CanvasGroup], then this node's clip mode should be set to [constant CLIP_CHILDREN_DISABLED] to avoid unexpected behavior.
	**/
	@:index(null)
	@:getter("get_clip_children_mode")
	@:setter("set_clip_children_mode")
	public var clip_children : Int;
#end
#if !use_properties
	/**
		If enabled, oversampling for this [CanvasItem] is automatically adjusted with scale.
	**/
	@:index(null)
	@:getter("get_oversampling_with_scale")
	@:setter("set_oversampling_with_scale")
	public var oversampling_with_scale : Int;
#end
#if use_properties
	/**
		The rendering layers in which this [CanvasItem] responds to [Light2D] nodes.
	**/
	@:index(null)
	@:getter("get_light_mask")
	@:setter("set_light_mask")
	public var light_mask(get, set) : Int;
#else

	/**
		The rendering layers in which this [CanvasItem] responds to [Light2D] nodes.
	**/
	@:index(null)
	@:getter("get_light_mask")
	@:setter("set_light_mask")
	public var light_mask : Int;
#end
#if use_properties
	/**
		The rendering layer in which this [CanvasItem] is rendered by [Viewport] nodes. A [Viewport] will render a [CanvasItem] if it and all its parents share a layer with the [Viewport]'s canvas cull mask.
		[b]Note:[/b] A [CanvasItem] does not inherit its parents' visibility layers. This means that if a parent [CanvasItem] does not have all the same layers as its child, the child may not be visible even if both the parent and child have [member visible] set to [code]true[/code]. For example, if a parent has layer 1 and a child has layer 2, the child will not be visible in a [Viewport] with the canvas cull mask set to layer 1 or 2 (see [member Viewport.canvas_cull_mask]). To ensure that both the parent and child are visible, the parent must have both layers 1 and 2, or the child must have [member top_level] set to [code]true[/code].
	**/
	@:index(null)
	@:getter("get_visibility_layer")
	@:setter("set_visibility_layer")
	public var visibility_layer(get, set) : Int;
#else

	/**
		The rendering layer in which this [CanvasItem] is rendered by [Viewport] nodes. A [Viewport] will render a [CanvasItem] if it and all its parents share a layer with the [Viewport]'s canvas cull mask.
		[b]Note:[/b] A [CanvasItem] does not inherit its parents' visibility layers. This means that if a parent [CanvasItem] does not have all the same layers as its child, the child may not be visible even if both the parent and child have [member visible] set to [code]true[/code]. For example, if a parent has layer 1 and a child has layer 2, the child will not be visible in a [Viewport] with the canvas cull mask set to layer 1 or 2 (see [member Viewport.canvas_cull_mask]). To ensure that both the parent and child are visible, the parent must have both layers 1 and 2, or the child must have [member top_level] set to [code]true[/code].
	**/
	@:index(null)
	@:getter("get_visibility_layer")
	@:setter("set_visibility_layer")
	public var visibility_layer : Int;
#end
#if use_properties
	/**
		The order in which this node is drawn. A node with a higher Z index will display in front of others. Must be between [constant RenderingServer.CANVAS_ITEM_Z_MIN] and [constant RenderingServer.CANVAS_ITEM_Z_MAX] (inclusive).
		[b]Note:[/b] The Z index does [b]not[/b] affect the order in which [CanvasItem] nodes are processed or the way input events are handled. This is especially important to keep in mind for [Control] nodes.
	**/
	@:index(null)
	@:getter("get_z_index")
	@:setter("set_z_index")
	public var z_index(get, set) : Int;
#else

	/**
		The order in which this node is drawn. A node with a higher Z index will display in front of others. Must be between [constant RenderingServer.CANVAS_ITEM_Z_MIN] and [constant RenderingServer.CANVAS_ITEM_Z_MAX] (inclusive).
		[b]Note:[/b] The Z index does [b]not[/b] affect the order in which [CanvasItem] nodes are processed or the way input events are handled. This is especially important to keep in mind for [Control] nodes.
	**/
	@:index(null)
	@:getter("get_z_index")
	@:setter("set_z_index")
	public var z_index : Int;
#end
#if use_properties
	/**
		If [code]true[/code], this node's final Z index is relative to its parent's Z index.
		For example, if [member z_index] is [code]2[/code] and its parent's final Z index is [code]3[/code], then this node's final Z index will be [code]5[/code] ([code]2 + 3[/code]).
	**/
	@:index(null)
	@:getter("is_z_relative")
	@:setter("set_z_as_relative")
	public var z_as_relative(get, set) : Bool;
#else

	/**
		If [code]true[/code], this node's final Z index is relative to its parent's Z index.
		For example, if [member z_index] is [code]2[/code] and its parent's final Z index is [code]3[/code], then this node's final Z index will be [code]5[/code] ([code]2 + 3[/code]).
	**/
	@:index(null)
	@:getter("is_z_relative")
	@:setter("set_z_as_relative")
	public var z_as_relative : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], this and child [CanvasItem] nodes with a higher Y position are rendered in front of nodes with a lower Y position. If [code]false[/code], this and child [CanvasItem] nodes are rendered normally in scene tree order.
		With Y-sorting enabled on a parent node ('A') but disabled on a child node ('B'), the child node ('B') is sorted but its children ('C1', 'C2', etc.) render together on the same Y position as the child node ('B'). This allows you to organize the render order of a scene without changing the scene tree.
		Nodes sort relative to each other only if they are on the same [member z_index].
	**/
	@:index(null)
	@:getter("is_y_sort_enabled")
	@:setter("set_y_sort_enabled")
	public var y_sort_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], this and child [CanvasItem] nodes with a higher Y position are rendered in front of nodes with a lower Y position. If [code]false[/code], this and child [CanvasItem] nodes are rendered normally in scene tree order.
		With Y-sorting enabled on a parent node ('A') but disabled on a child node ('B'), the child node ('B') is sorted but its children ('C1', 'C2', etc.) render together on the same Y position as the child node ('B'). This allows you to organize the render order of a scene without changing the scene tree.
		Nodes sort relative to each other only if they are on the same [member z_index].
	**/
	@:index(null)
	@:getter("is_y_sort_enabled")
	@:setter("set_y_sort_enabled")
	public var y_sort_enabled : Bool;
#end
#if !use_properties
	/**
		The filtering mode used to render this [CanvasItem]'s texture(s).
	**/
	@:index(null)
	@:getter("get_texture_filter")
	@:setter("set_texture_filter")
	public var texture_filter : Int;
#end
#if !use_properties
	/**
		The repeating mode used to render this [CanvasItem]'s texture(s). It affects what happens when the texture is sampled outside its extents, for example by setting a [member Sprite2D.region_rect] that is larger than the texture or assigning [Polygon2D] UV points outside the texture.
		[b]Note:[/b] [TextureRect] is not affected by [member texture_repeat], as it uses its own texture repeating implementation.
	**/
	@:index(null)
	@:getter("get_texture_repeat")
	@:setter("set_texture_repeat")
	public var texture_repeat : Int;
#end
#if use_properties
	/**
		If [code]true[/code], the parent [CanvasItem]'s [member material] is used as this node's material.
	**/
	@:index(null)
	@:getter("get_use_parent_material")
	@:setter("set_use_parent_material")
	public var use_parent_material(get, set) : Bool;
#else

	/**
		If [code]true[/code], the parent [CanvasItem]'s [member material] is used as this node's material.
	**/
	@:index(null)
	@:getter("get_use_parent_material")
	@:setter("set_use_parent_material")
	public var use_parent_material : Bool;
#end
	/**
		Called when [CanvasItem] has been requested to redraw (after [method queue_redraw] is called, either manually or by the engine).
		Corresponds to the [constant NOTIFICATION_DRAW] notification in [method Object._notification].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_draw")
	public function _draw():Void;
	/**
		Returns the internal canvas item [RID] used by the [RenderingServer] for this node.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_canvas_item")
	public function get_canvas_item():godot.RID;
#if use_properties
	public extern inline function set_visible(v: Bool): Bool {
		set_visible_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_visible")
	@:native("set_visible")
	public function set_visible_impl(visible:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_visible")
	public function set_visible(visible:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_visible")
	@:native("is_visible")
	public function get_visible():Bool;
	/**
		Returns [code]true[/code] if the node is present in the [SceneTree], its [member visible] property is [code]true[/code] and all its ancestors are also visible. If any ancestor is hidden, this node will not be visible in the scene tree, and is therefore not drawn (see [method _draw]).
		Visibility is checked only in parent nodes that inherit from [CanvasItem], [CanvasLayer], and [Window]. If the parent is of any other type (such as [Node], [AnimationPlayer], or [Node3D]), it is assumed to be visible.
		[b]Note:[/b] This method does not take [member visibility_layer] into account, so even if this method returns [code]true[/code], the node might end up not being rendered.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_visible_in_tree")
	public function is_visible_in_tree():Bool;
	/**
		Show the [CanvasItem] if it's currently hidden. This is equivalent to setting [member visible] to [code]true[/code].
		[b]Note:[/b] For controls that inherit [Popup], the correct way to make them visible is to call one of the multiple [code]popup*()[/code] functions instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("show")
	public function show():Void;
	/**
		Hide the [CanvasItem] if it's currently visible. This is equivalent to setting [member visible] to [code]false[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("hide")
	public function hide():Void;
	/**
		Queues the [CanvasItem] to redraw. During idle time, if [CanvasItem] is visible, [constant NOTIFICATION_DRAW] is sent and [method _draw] is called. This only occurs [b]once[/b] per frame, even if this method has been called multiple times.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("queue_redraw")
	public function queue_redraw():Void;
	/**
		Moves this node below its siblings, usually causing the node to draw on top of its siblings. Does nothing if this node does not have a parent. See also [method Node.move_child].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("move_to_front")
	public function move_to_front():Void;
#if use_properties
	public extern inline function set_top_level(v: Bool): Bool {
		set_top_level_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_as_top_level")
	@:native("set_top_level")
	public function set_top_level_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_as_top_level")
	@:native("set_as_top_level")
	public function set_top_level(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_set_as_top_level")
	@:native("is_set_as_top_level")
	public function get_top_level():Bool;
#if use_properties
	public extern inline function set_light_mask(v: Int): Int {
		set_light_mask_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_light_mask")
	@:native("set_light_mask")
	@:argMeta(0, ":meta"("int32"))
	public function set_light_mask_impl(@:meta("int32") light_mask:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_light_mask")
	@:argMeta(0, ":meta"("int32"))
	public function set_light_mask(@:meta("int32") light_mask:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_light_mask")
	public function get_light_mask():Int;
#if use_properties
	public extern inline function set_modulate(v: godot.Color): godot.Color {
		set_modulate_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_modulate")
	@:native("set_modulate")
	public function set_modulate_impl(modulate:godot.Color):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_modulate")
	public function set_modulate(modulate:godot.Color):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3444240500.)
	@:hash_compatibility(null)
	@:nativeName("get_modulate")
	public function get_modulate():godot.Color;
#if use_properties
	public extern inline function set_self_modulate(v: godot.Color): godot.Color {
		set_self_modulate_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_self_modulate")
	@:native("set_self_modulate")
	public function set_self_modulate_impl(self_modulate:godot.Color):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_self_modulate")
	public function set_self_modulate(self_modulate:godot.Color):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3444240500.)
	@:hash_compatibility(null)
	@:nativeName("get_self_modulate")
	public function get_self_modulate():godot.Color;
#if use_properties
	public extern inline function set_z_index(v: Int): Int {
		set_z_index_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_z_index")
	@:native("set_z_index")
	@:argMeta(0, ":meta"("int32"))
	public function set_z_index_impl(@:meta("int32") z_index:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_z_index")
	@:argMeta(0, ":meta"("int32"))
	public function set_z_index(@:meta("int32") z_index:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_z_index")
	public function get_z_index():Int;
#if use_properties
	public extern inline function set_z_as_relative(v: Bool): Bool {
		set_z_as_relative_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_z_as_relative")
	@:native("set_z_as_relative")
	public function set_z_as_relative_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_z_as_relative")
	public function set_z_as_relative(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_z_relative")
	@:native("is_z_relative")
	public function get_z_as_relative():Bool;
#if use_properties
	public extern inline function set_y_sort_enabled(v: Bool): Bool {
		set_y_sort_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_y_sort_enabled")
	@:native("set_y_sort_enabled")
	public function set_y_sort_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_y_sort_enabled")
	public function set_y_sort_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_y_sort_enabled")
	@:native("is_y_sort_enabled")
	public function get_y_sort_enabled():Bool;
#if use_properties
	public extern inline function set_show_behind_parent(v: Bool): Bool {
		set_show_behind_parent_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_behind_parent")
	@:native("set_show_behind_parent")
	public function set_show_behind_parent_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_behind_parent")
	@:native("set_draw_behind_parent")
	public function set_show_behind_parent(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_draw_behind_parent_enabled")
	@:native("is_draw_behind_parent_enabled")
	public function get_show_behind_parent():Bool;
	/**
		Draws a line from a 2D point to another, with a given color and width. It can be optionally antialiased. The [param from] and [param to] positions are defined in local space. See also [method draw_dashed_line], [method draw_multiline], and [method draw_polyline].
		If [param width] is negative, then a two-point primitive will be drawn instead of a four-point one. This means that when the CanvasItem is scaled, the line will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1562330099)
	@:hash_compatibility([2516941890.])
	@:nativeName("draw_line")
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("-1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1.0")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public function draw_line(from:godot.Vector2, to:godot.Vector2, color:godot.Color, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws a dashed line from a 2D point to another, with a given color and width. The [param from] and [param to] positions are defined in local space. See also [method draw_line], [method draw_multiline], and [method draw_polyline].
		If [param width] is negative, then a two-point primitives will be drawn instead of a four-point ones. This means that when the CanvasItem is scaled, the line parts will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
		[param dash] is the length of each dash in pixels, with the gap between each dash being the same length. If [param aligned] is [code]true[/code], the length of the first and last dashes may be shortened or lengthened to allow the line to begin and end at the precise points defined by [param from] and [param to]. Both ends are always symmetrical when [param aligned] is [code]true[/code]. If [param aligned] is [code]false[/code], all dashes will have the same length, but the line may appear incomplete at the end due to the dash length not dividing evenly into the line length. Only full dashes are drawn when [param aligned] is [code]false[/code].
		If [param antialiased] is [code]true[/code], half transparent "feathers" will be attached to the boundary, making outlines smooth.
		[b]Note:[/b] [param antialiased] is only effective if [param width] is greater than [code]0.0[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3653831622.)
	@:hash_compatibility([684651049, 2175215884.])
	@:nativeName("draw_dashed_line")
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("-1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1.0")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("2.0"))
	#if gdscript @:argMeta(4, ":noNullPad"("2.0")) #end
	@:argMeta(5, ":default_value"("true"))
	#if gdscript @:argMeta(5, ":noNullPad"("true")) #end
	@:argMeta(6, ":default_value"("false"))
	#if gdscript @:argMeta(6, ":noNullPad"("false")) #end
	public function draw_dashed_line(from:godot.Vector2, to:godot.Vector2, color:godot.Color, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:meta("float") @:default_value("2.0") #if gdscript @:noNullPad("2.0") #end dash:Float = 2., @:default_value("true") #if gdscript @:noNullPad("true") #end aligned:Bool = true, @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws interconnected line segments with a uniform [param color] and [param width] and optional antialiasing (supported only for positive [param width]). The [param points] array is defined in local space. When drawing large amounts of lines, this is faster than using individual [method draw_line] calls. To draw disconnected lines, use [method draw_multiline] instead. See also [method draw_polygon].
		If [param width] is negative, it will be ignored and the polyline will be drawn using [constant RenderingServer.PRIMITIVE_LINE_STRIP]. This means that when the CanvasItem is scaled, the polyline will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3797364428.)
	@:hash_compatibility([4175878946.])
	@:nativeName("draw_polyline")
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("-1.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1.0")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function draw_polyline(points:godot.PackedVector2Array, color:godot.Color, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws interconnected line segments with a uniform [param width], point-by-point coloring, and optional antialiasing (supported only for positive [param width]). Colors assigned to line points match by index between [param points] and [param colors], i.e. each line segment is filled with a gradient between the colors of the endpoints. The [param points] array is defined in local space. When drawing large amounts of lines, this is faster than using individual [method draw_line] calls. To draw disconnected lines, use [method draw_multiline_colors] instead. See also [method draw_polygon].
		If [param width] is negative, it will be ignored and the polyline will be drawn using [constant RenderingServer.PRIMITIVE_LINE_STRIP]. This means that when the CanvasItem is scaled, the polyline will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2311979562.)
	@:hash_compatibility([2239164197.])
	@:nativeName("draw_polyline_colors")
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("-1.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1.0")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function draw_polyline_colors(points:godot.PackedVector2Array, colors:godot.PackedColorArray, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws an unfilled elliptical arc between the given angles with a uniform [param color] and [param width] and optional antialiasing (supported only for positive [param width]). The larger the value of [param point_count], the smoother the curve. For circular arcs, see [method draw_arc]. See also [method draw_ellipse].
		If [param width] is negative, it will be ignored and the arc will be drawn using [constant RenderingServer.PRIMITIVE_LINE_STRIP]. This means that when the CanvasItem is scaled, the arc will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
		The arc is drawn from [param start_angle] towards the value of [param end_angle] so in clockwise direction if [code]start_angle < end_angle[/code] and counter-clockwise otherwise. Passing the same angles but in reversed order will produce the same arc. If absolute difference of [param start_angle] and [param end_angle] is greater than [constant @GDScript.TAU] radians, then a full ellipse is drawn (i.e. arc will not overlap itself).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(936174114)
	@:hash_compatibility(null)
	@:nativeName("draw_ellipse_arc")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(2, ":meta"("float"))
	@:argMeta(3, ":meta"("float"))
	@:argMeta(4, ":meta"("float"))
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(7, ":meta"("float"))
	@:argMeta(7, ":default_value"("-1.0"))
	#if gdscript @:argMeta(7, ":noNullPad"("-1.0")) #end
	@:argMeta(8, ":default_value"("false"))
	#if gdscript @:argMeta(8, ":noNullPad"("false")) #end
	public function draw_ellipse_arc(center:godot.Vector2, @:meta("float") major:Float, @:meta("float") minor:Float, @:meta("float") start_angle:Float, @:meta("float") end_angle:Float, @:meta("int32") point_count:Int, color:godot.Color, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws an unfilled arc between the given angles with a uniform [param color] and [param width] and optional antialiasing (supported only for positive [param width]). The larger the value of [param point_count], the smoother the curve. [param center] is defined in local space. For elliptical arcs, see [method draw_ellipse_arc]. See also [method draw_circle].
		If [param width] is negative, it will be ignored and the arc will be drawn using [constant RenderingServer.PRIMITIVE_LINE_STRIP]. This means that when the CanvasItem is scaled, the arc will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
		The arc is drawn from [param start_angle] towards the value of [param end_angle] so in clockwise direction if [code]start_angle < end_angle[/code] and counter-clockwise otherwise. Passing the same angles but in reversed order will produce the same arc. If absolute difference of [param start_angle] and [param end_angle] is greater than [constant @GDScript.TAU] radians, then a full circle arc is drawn (i.e. arc will not overlap itself).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4140652635.)
	@:hash_compatibility([3486841771.])
	@:nativeName("draw_arc")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(2, ":meta"("float"))
	@:argMeta(3, ":meta"("float"))
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(6, ":meta"("float"))
	@:argMeta(6, ":default_value"("-1.0"))
	#if gdscript @:argMeta(6, ":noNullPad"("-1.0")) #end
	@:argMeta(7, ":default_value"("false"))
	#if gdscript @:argMeta(7, ":noNullPad"("false")) #end
	public function draw_arc(center:godot.Vector2, @:meta("float") radius:Float, @:meta("float") start_angle:Float, @:meta("float") end_angle:Float, @:meta("int32") point_count:Int, color:godot.Color, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws multiple disconnected lines with a uniform [param width] and [param color]. Each line is defined by two consecutive points from [param points] array in local space, i.e. i-th segment consists of [code]points[2 * i][/code], [code]points[2 * i + 1][/code] endpoints. When drawing large amounts of lines, this is faster than using individual [method draw_line] calls. To draw interconnected lines, use [method draw_polyline] instead.
		If [param width] is negative, then two-point primitives will be drawn instead of a four-point ones. This means that when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
		[b]Note:[/b] [param antialiased] is only effective if [param width] is greater than [code]0.0[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3797364428.)
	@:hash_compatibility([2239075205., 4230657331.])
	@:nativeName("draw_multiline")
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("-1.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1.0")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function draw_multiline(points:godot.PackedVector2Array, color:godot.Color, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws multiple disconnected lines with a uniform [param width] and segment-by-segment coloring. Each segment is defined by two consecutive points from [param points] array in local space and a corresponding color from [param colors] array, i.e. i-th segment consists of [code]points[2 * i][/code], [code]points[2 * i + 1][/code] endpoints and has [code]colors[i][/code] color. When drawing large amounts of lines, this is faster than using individual [method draw_line] calls. To draw interconnected lines, use [method draw_polyline_colors] instead.
		If [param width] is negative, then two-point primitives will be drawn instead of a four-point ones. This means that when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
		[b]Note:[/b] [param antialiased] is only effective if [param width] is greater than [code]0.0[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2311979562.)
	@:hash_compatibility([4072951537., 235933050])
	@:nativeName("draw_multiline_colors")
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("-1.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1.0")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function draw_multiline_colors(points:godot.PackedVector2Array, colors:godot.PackedColorArray, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws a rectangle. If [param filled] is [code]true[/code], the rectangle will be filled with the [param color] specified. If [param filled] is [code]false[/code], the rectangle will be drawn as a stroke with the [param color] and [param width] specified. The [param rect] is specified in local space. See also [method draw_texture_rect].
		If [param width] is negative, then two-point primitives will be drawn instead of a four-point ones. This means that when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
		If [param antialiased] is [code]true[/code], half transparent "feathers" will be attached to the boundary, making outlines smooth.
		[b]Note:[/b] [param width] is only effective if [param filled] is [code]false[/code].
		[b]Note:[/b] Unfilled rectangles drawn with a negative [param width] may not display perfectly. For example, corners may be missing or brighter due to overlapping lines (for a translucent [param color]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2773573813.)
	@:hash_compatibility([2417231121., 84391229])
	@:nativeName("draw_rect")
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("-1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1.0")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public function draw_rect(rect:godot.Rect2, color:godot.Color, @:default_value("true") #if gdscript @:noNullPad("true") #end filled:Bool = true, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws a circle, with [param position] defined in local space. See also [method draw_ellipse], [method draw_arc], [method draw_polyline], and [method draw_polygon].
		If [param filled] is [code]true[/code], the circle will be filled with the [param color] specified. If [param filled] is [code]false[/code], the circle will be drawn as a stroke with the [param color] and [param width] specified.
		If [param width] is negative, then two-point primitives will be drawn instead of a four-point ones. This means that when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
		If [param antialiased] is [code]true[/code], half transparent "feathers" will be attached to the boundary, making outlines smooth.
		[b]Note:[/b] [param width] is only effective if [param filled] is [code]false[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3153026596.)
	@:hash_compatibility([3063020269.])
	@:nativeName("draw_circle")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(3, ":default_value"("true"))
	#if gdscript @:argMeta(3, ":noNullPad"("true")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1.0"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1.0")) #end
	@:argMeta(5, ":default_value"("false"))
	#if gdscript @:argMeta(5, ":noNullPad"("false")) #end
	public function draw_circle(position:godot.Vector2, @:meta("float") radius:Float, color:godot.Color, @:default_value("true") #if gdscript @:noNullPad("true") #end filled:Bool = true, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws an ellipse with semi-major axis [param major] and semi-minor axis [param minor]. See also [method draw_circle], [method draw_ellipse_arc], [method draw_polyline], and [method draw_polygon].
		If [param filled] is [code]true[/code], the ellipse will be filled with the [param color] specified. If [param filled] is [code]false[/code], the ellipse will be drawn as a stroke with the [param color] and [param width] specified.
		If [param width] is negative, then two-point primitives will be drawn instead of four-point ones. This means that when the CanvasItem is scaled, the lines will remain thin. If this behavior is not desired, then pass a positive [param width] like [code]1.0[/code].
		If [param antialiased] is [code]true[/code], half transparent "feathers" will be attached to the boundary, making outlines smooth.
		[b]Note:[/b] [param width] is only effective if [param filled] is [code]false[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3790774806.)
	@:hash_compatibility(null)
	@:nativeName("draw_ellipse")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(2, ":meta"("float"))
	@:argMeta(4, ":default_value"("true"))
	#if gdscript @:argMeta(4, ":noNullPad"("true")) #end
	@:argMeta(5, ":meta"("float"))
	@:argMeta(5, ":default_value"("-1.0"))
	#if gdscript @:argMeta(5, ":noNullPad"("-1.0")) #end
	@:argMeta(6, ":default_value"("false"))
	#if gdscript @:argMeta(6, ":noNullPad"("false")) #end
	public function draw_ellipse(position:godot.Vector2, @:meta("float") major:Float, @:meta("float") minor:Float, color:godot.Color, @:default_value("true") #if gdscript @:noNullPad("true") #end filled:Bool = true, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end width:Float = -1., @:default_value("false") #if gdscript @:noNullPad("false") #end antialiased:Bool = false):Void;
	/**
		Draws a texture at a given position. The [param position] is defined in local space.
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(520200117)
	@:hash_compatibility([1695860435])
	@:nativeName("draw_texture")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(2, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	public function draw_texture(@:meta("required") texture:godot.Texture2D, position:godot.Vector2, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color):Void;
	/**
		Draws a textured rectangle at a given position, optionally modulated by a color. The [param rect] is defined in local space. If [param transpose] is [code]true[/code], the texture will have its X and Y coordinates swapped. See also [method draw_rect] and [method draw_texture_rect_region].
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3832805018.)
	@:hash_compatibility([3204081724.])
	@:nativeName("draw_texture_rect")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(3, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public function draw_texture_rect(@:meta("required") texture:godot.Texture2D, rect:godot.Rect2, tile:Bool, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("false") #if gdscript @:noNullPad("false") #end transpose:Bool = false):Void;
	/**
		Draws a textured rectangle from a texture's region (specified by [param src_rect]) at a given position in local space, optionally modulated by a color. If [param transpose] is [code]true[/code], the texture will have its X and Y coordinates swapped. See also [method draw_texture_rect].
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3883821411.)
	@:hash_compatibility([3196597532.])
	@:nativeName("draw_texture_rect_region")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(3, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	@:argMeta(5, ":default_value"("true"))
	#if gdscript @:argMeta(5, ":noNullPad"("true")) #end
	public function draw_texture_rect_region(@:meta("required") texture:godot.Texture2D, rect:godot.Rect2, src_rect:godot.Rect2, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("false") #if gdscript @:noNullPad("false") #end transpose:Bool = false, @:default_value("true") #if gdscript @:noNullPad("true") #end clip_uv:Bool = true):Void;
	/**
		Draws a textured rectangle region of the multichannel signed distance field texture at a given position, optionally modulated by a color. The [param rect] is defined in local space. See [member FontFile.multichannel_signed_distance_field] for more information and caveats about MSDF font rendering.
		If [param outline] is positive, each alpha channel value of pixel in region is set to maximum value of true distance in the [param outline] radius.
		Value of the [param pixel_range] should the same that was used during distance field texture generation.
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4219163252.)
	@:hash_compatibility([2672026175.])
	@:nativeName("draw_msdf_texture_rect_region")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(3, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(4, ":meta"("double"))
	@:argMeta(4, ":default_value"("0.0"))
	#if gdscript @:argMeta(4, ":noNullPad"("0.0")) #end
	@:argMeta(5, ":meta"("double"))
	@:argMeta(5, ":default_value"("4.0"))
	#if gdscript @:argMeta(5, ":noNullPad"("4.0")) #end
	@:argMeta(6, ":meta"("double"))
	@:argMeta(6, ":default_value"("1.0"))
	#if gdscript @:argMeta(6, ":noNullPad"("1.0")) #end
	public function draw_msdf_texture_rect_region(@:meta("required") texture:godot.Texture2D, rect:godot.Rect2, src_rect:godot.Rect2, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:meta("double") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end outline:Float = 0., @:meta("double") @:default_value("4.0") #if gdscript @:noNullPad("4.0") #end pixel_range:Float = 4., @:meta("double") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end scale:Float = 1.):Void;
	/**
		Draws a textured rectangle region of the font texture with LCD subpixel anti-aliasing at a given position, optionally modulated by a color. The [param rect] is defined in local space.
		Texture is drawn using the following blend operation, blend mode of the [CanvasItemMaterial] is ignored:
		[codeblock]
		dst.r = texture.r * modulate.r * modulate.a + dst.r * (1.0 - texture.r * modulate.a);
		dst.g = texture.g * modulate.g * modulate.a + dst.g * (1.0 - texture.g * modulate.a);
		dst.b = texture.b * modulate.b * modulate.a + dst.b * (1.0 - texture.b * modulate.a);
		dst.a = modulate.a + dst.a * (1.0 - modulate.a);
		[/codeblock]
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3212350954.)
	@:hash_compatibility([169610548])
	@:nativeName("draw_lcd_texture_rect_region")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(3, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	public function draw_lcd_texture_rect_region(@:meta("required") texture:godot.Texture2D, rect:godot.Rect2, src_rect:godot.Rect2, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color):Void;
	/**
		Draws a styled rectangle. The [param rect] is defined in local space.
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(388176283)
	@:hash_compatibility(null)
	@:nativeName("draw_style_box")
	@:argMeta(0, ":meta"("required"))
	public function draw_style_box(@:meta("required") style_box:godot.StyleBox, rect:godot.Rect2):Void;
	/**
		Draws a custom primitive. 1 point for a point, 2 points for a line, 3 points for a triangle, and 4 points for a quad. If 0 points or more than 4 points are specified, nothing will be drawn and an error message will be printed. The [param points] array is defined in local space. See also [method draw_line], [method draw_polyline], [method draw_polygon], and [method draw_rect].
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3288481815.)
	@:hash_compatibility([2248678295.])
	@:nativeName("draw_primitive")
	@:argMeta(3, ":default_value"("null"))
	#if gdscript @:argMeta(3, ":noNullPad"("null")) #end
	public function draw_primitive(points:godot.PackedVector2Array, colors:godot.PackedColorArray, uvs:godot.PackedVector2Array, @:default_value("null") #if gdscript @:noNullPad("null") #end texture:godot.Texture2D = null):Void;
	/**
		Draws a solid polygon of any number of points, convex or concave. Unlike [method draw_colored_polygon], each point's color can be changed individually. The [param points] array is defined in local space. See also [method draw_polyline] and [method draw_polyline_colors]. If you need more flexibility (such as being able to use bones), use [method RenderingServer.canvas_item_add_triangle_array] instead.
		[b]Note:[/b] If you frequently redraw the same polygon with a large number of vertices, consider pre-calculating the triangulation with [method Geometry2D.triangulate_polygon] and using [method draw_mesh], [method draw_multimesh], or [method RenderingServer.canvas_item_add_triangle_array].
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(974537912)
	@:hash_compatibility([2683625537.])
	@:nativeName("draw_polygon")
	@:argMeta(2, ":default_value"("PackedVector2Array()"))
	#if gdscript @:argMeta(2, ":noNullPad"("PackedVector2Array()")) #end
	@:argMeta(3, ":default_value"("null"))
	#if gdscript @:argMeta(3, ":noNullPad"("null")) #end
	public function draw_polygon(points:godot.PackedVector2Array, colors:godot.PackedColorArray, @:default_value("PackedVector2Array()") #if gdscript @:noNullPad("PackedVector2Array()") #end ?uvs:godot.PackedVector2Array, @:default_value("null") #if gdscript @:noNullPad("null") #end texture:godot.Texture2D = null):Void;
	/**
		Draws a colored polygon of any number of points, convex or concave. The points in the [param points] array are defined in local space. Unlike [method draw_polygon], a single color must be specified for the whole polygon.
		[b]Note:[/b] If you frequently redraw the same polygon with a large number of vertices, consider pre-calculating the triangulation with [method Geometry2D.triangulate_polygon] and using [method draw_mesh], [method draw_multimesh], or [method RenderingServer.canvas_item_add_triangle_array].
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(15245644)
	@:hash_compatibility([1659099617])
	@:nativeName("draw_colored_polygon")
	@:argMeta(2, ":default_value"("PackedVector2Array()"))
	#if gdscript @:argMeta(2, ":noNullPad"("PackedVector2Array()")) #end
	@:argMeta(3, ":default_value"("null"))
	#if gdscript @:argMeta(3, ":noNullPad"("null")) #end
	public function draw_colored_polygon(points:godot.PackedVector2Array, color:godot.Color, @:default_value("PackedVector2Array()") #if gdscript @:noNullPad("PackedVector2Array()") #end ?uvs:godot.PackedVector2Array, @:default_value("null") #if gdscript @:noNullPad("null") #end texture:godot.Texture2D = null):Void;
	/**
		Draws [param text] using the specified [param font] at the [param pos] in local space (bottom-left corner using the baseline of the font). The text will have its color multiplied by [param modulate]. If [param width] is greater than or equal to 0, the text will be clipped if it exceeds the specified width. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
		[b]Example:[/b] Draw "Hello world", using the project's default font:
		[codeblocks]
		[gdscript]
		draw_string(ThemeDB.fallback_font, Vector2(64, 64), "Hello world", HORIZONTAL_ALIGNMENT_LEFT, -1, ThemeDB.fallback_font_size)
		[/gdscript]
		[csharp]
		DrawString(ThemeDB.FallbackFont, new Vector2(64, 64), "Hello world", HorizontalAlignment.Left, -1, ThemeDB.FallbackFontSize);
		[/csharp]
		[/codeblocks]
		See also [method Font.draw_string].
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(719605945)
	@:hash_compatibility([728290553, 2552080639.])
	@:nativeName("draw_string")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(3, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("16"))
	#if gdscript @:argMeta(5, ":noNullPad"("16")) #end
	@:argMeta(6, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(6, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(7, ":default_value"("3"))
	#if gdscript @:argMeta(7, ":noNullPad"("3")) #end
	@:argMeta(8, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(8, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(9, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(9, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	@:argMeta(10, ":meta"("float"))
	@:argMeta(10, ":default_value"("0.0"))
	#if gdscript @:argMeta(10, ":noNullPad"("0.0")) #end
	public function draw_string(@:meta("required") font:godot.Font, pos:godot.Vector2, text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Breaks [param text] into lines and draws it using the specified [param font] at the [param pos] in local space (top-left corner). The text will have its color multiplied by [param modulate]. If [param width] is greater than or equal to 0, the text will be clipped if it exceeds the specified width. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2341488182.)
	@:hash_compatibility([1927038192, 4002645436.])
	@:nativeName("draw_multiline_string")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(3, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("16"))
	#if gdscript @:argMeta(5, ":noNullPad"("16")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("-1"))
	#if gdscript @:argMeta(6, ":noNullPad"("-1")) #end
	@:argMeta(7, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(7, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(8, ":default_value"("3"))
	#if gdscript @:argMeta(8, ":noNullPad"("3")) #end
	@:argMeta(9, ":default_value"("3"))
	#if gdscript @:argMeta(9, ":noNullPad"("3")) #end
	@:argMeta(10, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(10, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(11, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(11, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	@:argMeta(12, ":meta"("float"))
	@:argMeta(12, ":default_value"("0.0"))
	#if gdscript @:argMeta(12, ":noNullPad"("0.0")) #end
	public function draw_multiline_string(@:meta("required") font:godot.Font, pos:godot.Vector2, text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end max_lines:Int = -1, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("3") #if gdscript @:noNullPad("3") #end ?brk_flags:godot.TextServer_LineBreakFlag, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Draws [param text] outline using the specified [param font] at the [param pos] in local space (bottom-left corner using the baseline of the font). The text will have its color multiplied by [param modulate]. If [param width] is greater than or equal to 0, the text will be clipped if it exceeds the specified width. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(707403449)
	@:hash_compatibility([340562381, 850005221])
	@:nativeName("draw_string_outline")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(3, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("16"))
	#if gdscript @:argMeta(5, ":noNullPad"("16")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("1"))
	#if gdscript @:argMeta(6, ":noNullPad"("1")) #end
	@:argMeta(7, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(7, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(8, ":default_value"("3"))
	#if gdscript @:argMeta(8, ":noNullPad"("3")) #end
	@:argMeta(9, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(9, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(10, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(10, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	@:argMeta(11, ":meta"("float"))
	@:argMeta(11, ":default_value"("0.0"))
	#if gdscript @:argMeta(11, ":noNullPad"("0.0")) #end
	public function draw_string_outline(@:meta("required") font:godot.Font, pos:godot.Vector2, text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:meta("int32") @:default_value("1") #if gdscript @:noNullPad("1") #end size:Int = 1, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Breaks [param text] to the lines and draws text outline using the specified [param font] at the [param pos] in local space (top-left corner). The text will have its color multiplied by [param modulate]. If [param width] is greater than or equal to 0, the text will be clipped if it exceeds the specified width. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3050414441.)
	@:hash_compatibility([1912318525, 3717870722.])
	@:nativeName("draw_multiline_string_outline")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":default_value"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT"))
	#if gdscript @:argMeta(3, ":noNullPad"("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("16"))
	#if gdscript @:argMeta(5, ":noNullPad"("16")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("-1"))
	#if gdscript @:argMeta(6, ":noNullPad"("-1")) #end
	@:argMeta(7, ":meta"("int32"))
	@:argMeta(7, ":default_value"("1"))
	#if gdscript @:argMeta(7, ":noNullPad"("1")) #end
	@:argMeta(8, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(8, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(9, ":default_value"("3"))
	#if gdscript @:argMeta(9, ":noNullPad"("3")) #end
	@:argMeta(10, ":default_value"("3"))
	#if gdscript @:argMeta(10, ":noNullPad"("3")) #end
	@:argMeta(11, ":default_value"("TextServer.Direction.DIRECTION_AUTO"))
	#if gdscript @:argMeta(11, ":noNullPad"("TextServer.Direction.DIRECTION_AUTO")) #end
	@:argMeta(12, ":default_value"("TextServer.Orientation.ORIENTATION_HORIZONTAL"))
	#if gdscript @:argMeta(12, ":noNullPad"("TextServer.Orientation.ORIENTATION_HORIZONTAL")) #end
	@:argMeta(13, ":meta"("float"))
	@:argMeta(13, ":default_value"("0.0"))
	#if gdscript @:argMeta(13, ":noNullPad"("0.0")) #end
	public function draw_multiline_string_outline(@:meta("required") font:godot.Font, pos:godot.Vector2, text:String, @:default_value("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #if gdscript @:noNullPad("HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT") #end alignment:godot.HorizontalAlignment = godot.HorizontalAlignment.HORIZONTAL_ALIGNMENT_LEFT, @:meta("float") @:default_value("-1") #if gdscript @:noNullPad("-1") #end width:Float = -1., @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end max_lines:Int = -1, @:meta("int32") @:default_value("1") #if gdscript @:noNullPad("1") #end size:Int = 1, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:default_value("3") #if gdscript @:noNullPad("3") #end ?brk_flags:godot.TextServer_LineBreakFlag, @:default_value("3") #if gdscript @:noNullPad("3") #end ?justification_flags:godot.TextServer_JustificationFlag, @:default_value("TextServer.Direction.DIRECTION_AUTO") #if gdscript @:noNullPad("TextServer.Direction.DIRECTION_AUTO") #end direction:godot.TextServer_Direction = godot.TextServer_Direction.DIRECTION_AUTO, @:default_value("TextServer.Orientation.ORIENTATION_HORIZONTAL") #if gdscript @:noNullPad("TextServer.Orientation.ORIENTATION_HORIZONTAL") #end orientation:godot.TextServer_Orientation = godot.TextServer_Orientation.ORIENTATION_HORIZONTAL, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Draws a string first character using a custom font. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used. [param pos] is defined in local space.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1336210142)
	@:hash_compatibility([3339793283., 2329089032.])
	@:nativeName("draw_char")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("16"))
	#if gdscript @:argMeta(3, ":noNullPad"("16")) #end
	@:argMeta(4, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(4, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(5, ":meta"("float"))
	@:argMeta(5, ":default_value"("0.0"))
	#if gdscript @:argMeta(5, ":noNullPad"("0.0")) #end
	public function draw_char(@:meta("required") font:godot.Font, pos:godot.Vector2, char:String, @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Draws a string first character outline using a custom font. If [param oversampling] is greater than zero, it is used as font oversampling factor, otherwise viewport oversampling settings are used. [param pos] is defined in local space.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1846384149)
	@:hash_compatibility([3302344391., 419453826])
	@:nativeName("draw_char_outline")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("16"))
	#if gdscript @:argMeta(3, ":noNullPad"("16")) #end
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(5, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	@:argMeta(6, ":meta"("float"))
	@:argMeta(6, ":default_value"("0.0"))
	#if gdscript @:argMeta(6, ":noNullPad"("0.0")) #end
	public function draw_char_outline(@:meta("required") font:godot.Font, pos:godot.Vector2, char:String, @:meta("int32") @:default_value("16") #if gdscript @:noNullPad("16") #end font_size:Int = 16, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end size:Int = -1, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end oversampling:Float = 0.):Void;
	/**
		Draws a [Mesh] in 2D, using the provided texture. See [MeshInstance2D] for related documentation. The [param transform] is defined in local space.
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(153818295)
	@:hash_compatibility([1634855856])
	@:nativeName("draw_mesh")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(2, ":default_value"("Transform2D(1, 0, 0, 1, 0, 0)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Transform2D(1, 0, 0, 1, 0, 0)")) #end
	@:argMeta(3, ":default_value"("Color(1, 1, 1, 1)"))
	#if gdscript @:argMeta(3, ":noNullPad"("Color(1, 1, 1, 1)")) #end
	public function draw_mesh(@:meta("required") mesh:godot.Mesh, texture:godot.Texture2D, @:default_value("Transform2D(1, 0, 0, 1, 0, 0)") #if gdscript @:noNullPad("Transform2D(1, 0, 0, 1, 0, 0)") #end ?transform:godot.Transform2D, @:default_value("Color(1, 1, 1, 1)") #if gdscript @:noNullPad("Color(1, 1, 1, 1)") #end ?modulate:godot.Color):Void;
	/**
		Draws a [MultiMesh] in 2D with the provided texture. See [MultiMeshInstance2D] for related documentation.
		[b]Note:[/b] Styleboxes, textures, and meshes stored only inside local variables should [b]not[/b] be used with this method in GDScript, because the drawing operation doesn't begin immediately once this method is called. In GDScript, when the function with the local variables ends, the local variables get destroyed before the rendering takes place.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(937992368)
	@:hash_compatibility(null)
	@:nativeName("draw_multimesh")
	@:argMeta(0, ":meta"("required"))
	public function draw_multimesh(@:meta("required") multimesh:godot.MultiMesh, texture:godot.Texture2D):Void;
	/**
		Sets a custom local transform for drawing via components. Anything drawn afterwards will be transformed by this.
		[b]Note:[/b] [member FontFile.oversampling] does [i]not[/i] take [param scale] into account. This means that scaling up/down will cause bitmap fonts and rasterized (non-MSDF) dynamic fonts to appear blurry or pixelated. To ensure text remains crisp regardless of scale, you can enable MSDF font rendering by enabling [member ProjectSettings.gui/theme/default_font_multichannel_signed_distance_field] (applies to the default project font only), or enabling [b]Multichannel Signed Distance Field[/b] in the import options of a DynamicFont for custom fonts. On system fonts, [member SystemFont.multichannel_signed_distance_field] can be enabled in the inspector.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(288975085)
	@:hash_compatibility([3283884939.])
	@:nativeName("draw_set_transform")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("0.0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0.0")) #end
	@:argMeta(2, ":default_value"("Vector2(1, 1)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Vector2(1, 1)")) #end
	public function draw_set_transform(position:godot.Vector2, @:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end rotation:Float = 0., @:default_value("Vector2(1, 1)") #if gdscript @:noNullPad("Vector2(1, 1)") #end ?scale:godot.Vector2):Void;
	/**
		Sets a custom local transform for drawing via matrix. Anything drawn afterwards will be transformed by this.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2761652528.)
	@:hash_compatibility(null)
	@:nativeName("draw_set_transform_matrix")
	public function draw_set_transform_matrix(xform:godot.Transform2D):Void;
	/**
		Subsequent drawing commands will be ignored unless they fall within the specified animation slice. This is a faster way to implement animations that loop on background rather than redrawing constantly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3112831842.)
	@:hash_compatibility([2295343543.])
	@:nativeName("draw_animation_slice")
	@:argMeta(0, ":meta"("double"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("double"))
	@:argMeta(3, ":meta"("double"))
	@:argMeta(3, ":default_value"("0.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0.0")) #end
	public function draw_animation_slice(@:meta("double") animation_length:Float, @:meta("double") slice_begin:Float, @:meta("double") slice_end:Float, @:meta("double") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end offset:Float = 0.):Void;
	/**
		After submitting all animations slices via [method draw_animation_slice], this function can be used to revert drawing to its default state (all subsequent drawing commands will be visible). If you don't care about this particular use case, usage of this function after submitting the slices is not required.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("draw_end_animation")
	public function draw_end_animation():Void;
	/**
		Returns the transform matrix of this [CanvasItem].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814499831.)
	@:hash_compatibility(null)
	@:nativeName("get_transform")
	public function get_transform():godot.Transform2D;
	/**
		Returns the global transform matrix of this item, i.e. the combined transform up to the topmost [CanvasItem] node. The topmost item is a [CanvasItem] that either has no parent, has non-[CanvasItem] parent or it has [member top_level] enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814499831.)
	@:hash_compatibility(null)
	@:nativeName("get_global_transform")
	public function get_global_transform():godot.Transform2D;
	/**
		Returns the transform from the local coordinate system of this [CanvasItem] to the [Viewport]s coordinate system.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814499831.)
	@:hash_compatibility(null)
	@:nativeName("get_global_transform_with_canvas")
	public function get_global_transform_with_canvas():godot.Transform2D;
	/**
		Returns the transform of this node, converted from its registered canvas's coordinate system to its viewport embedder's coordinate system. See also [method Viewport.get_final_transform] and [method Node.get_viewport].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814499831.)
	@:hash_compatibility(null)
	@:nativeName("get_viewport_transform")
	public function get_viewport_transform():godot.Transform2D;
	/**
		Returns this node's viewport boundaries as a [Rect2]. See also [method Node.get_viewport].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1639390495)
	@:hash_compatibility(null)
	@:nativeName("get_viewport_rect")
	public function get_viewport_rect():godot.Rect2;
	/**
		Returns the transform of this node, converted from its registered canvas's coordinate system to its viewport's coordinate system. See also [method Node.get_viewport].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814499831.)
	@:hash_compatibility(null)
	@:nativeName("get_canvas_transform")
	public function get_canvas_transform():godot.Transform2D;
	/**
		Returns the transform of this [CanvasItem] in global screen coordinates (i.e. taking window position into account). Mostly useful for editor plugins.
		Equivalent to [method get_global_transform_with_canvas] if the window is embedded (see [member Viewport.gui_embed_subwindows]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814499831.)
	@:hash_compatibility(null)
	@:nativeName("get_screen_transform")
	public function get_screen_transform():godot.Transform2D;
	/**
		Returns the mouse's position in this [CanvasItem] using the local coordinate system of this [CanvasItem].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("get_local_mouse_position")
	public function get_local_mouse_position():godot.Vector2;
	/**
		Returns mouse cursor's global position relative to the [CanvasLayer] that contains this node.
		[b]Note:[/b] For screen-space coordinates (e.g. when using a non-embedded [Popup]), you can use [method DisplayServer.mouse_get_position].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("get_global_mouse_position")
	public function get_global_mouse_position():godot.Vector2;
	/**
		Returns the [RID] of the [World2D] canvas where this node is registered to, used by the [RenderingServer].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_canvas")
	public function get_canvas():godot.RID;
	/**
		Returns the [CanvasLayer] that contains this node, or [code]null[/code] if the node is not in any [CanvasLayer].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2602762519.)
	@:hash_compatibility(null)
	@:nativeName("get_canvas_layer_node")
	public function get_canvas_layer_node():godot.CanvasLayer;
	/**
		Returns the [World2D] this node is registered to.
		Usually, this is the same as this node's viewport (see [method Node.get_viewport] and [method Viewport.find_world_2d]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339128592.)
	@:hash_compatibility(null)
	@:nativeName("get_world_2d")
	public function get_world_2d():godot.World2D;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2757459619.)
	@:hash_compatibility(null)
	@:nativeName("set_material")
	public function set_material(material:godot.Material):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(5934680)
	@:hash_compatibility(null)
	@:nativeName("get_material")
	public function get_material():godot.Material;
	/**
		Set the value of a shader uniform for this instance only ([url=$DOCS_URL/tutorials/shaders/shader_reference/shading_language.html#per-instance-uniforms]per-instance uniform[/url]). See also [method ShaderMaterial.set_shader_parameter] to assign a uniform on all instances using the same [ShaderMaterial].
		[b]Note:[/b] For a shader uniform to be assignable on a per-instance basis, it [i]must[/i] be defined with [code]instance uniform ...[/code] rather than [code]uniform ...[/code] in the shader code.
		[b]Note:[/b] [param name] is case-sensitive and must match the name of the uniform in the code exactly (not the capitalized name in the inspector).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3776071444.)
	@:hash_compatibility(null)
	@:nativeName("set_instance_shader_parameter")
	public function set_instance_shader_parameter(name:godot.StringName, value:Dynamic):Void;
	/**
		Get the value of a shader parameter as set on this instance.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2760726917.)
	@:hash_compatibility(null)
	@:nativeName("get_instance_shader_parameter")
	public function get_instance_shader_parameter(name:godot.StringName):Dynamic;
#if use_properties
	public extern inline function set_use_parent_material(v: Bool): Bool {
		set_use_parent_material_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_parent_material")
	@:native("set_use_parent_material")
	public function set_use_parent_material_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_parent_material")
	public function set_use_parent_material(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_use_parent_material")
	public function get_use_parent_material():Bool;
	/**
		If [code]true[/code], the node will receive [constant NOTIFICATION_LOCAL_TRANSFORM_CHANGED] whenever its local transform changes.
		[b]Note:[/b] Many canvas items such as [Bone2D] or [CollisionShape2D] automatically enable this in order to function correctly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_notify_local_transform")
	public function set_notify_local_transform(enable:Bool):Void;
	/**
		Returns [code]true[/code] if the node receives [constant NOTIFICATION_LOCAL_TRANSFORM_CHANGED] whenever its local transform changes. This is enabled with [method set_notify_local_transform].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_local_transform_notification_enabled")
	public function is_local_transform_notification_enabled():Bool;
	/**
		If [code]true[/code], the node will receive [constant NOTIFICATION_TRANSFORM_CHANGED] whenever its global transform changes.
		[b]Note:[/b] Many canvas items such as [Camera2D] or [Light2D] automatically enable this in order to function correctly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_notify_transform")
	public function set_notify_transform(enable:Bool):Void;
	/**
		Returns [code]true[/code] if the node receives [constant NOTIFICATION_TRANSFORM_CHANGED] whenever its global transform changes. This is enabled with [method set_notify_transform].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_transform_notification_enabled")
	public function is_transform_notification_enabled():Bool;
	/**
		Forces the node's transform to update. Fails if the node is not inside the tree. See also [method get_transform].
		[b]Note:[/b] For performance reasons, transform changes are usually accumulated and applied [i]once[/i] at the end of the frame. The update propagates through [CanvasItem] children, as well. Therefore, use this method only when you need an up-to-date transform (such as during physics operations).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("force_update_transform")
	public function force_update_transform():Void;
	/**
		Transforms [param viewport_point] from the viewport's coordinates to this node's local coordinates.
		For the opposite operation, use [method get_global_transform_with_canvas].
		[codeblock]
		var viewport_point = get_global_transform_with_canvas() * local_point
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2656412154.)
	@:hash_compatibility(null)
	@:nativeName("make_canvas_position_local")
	public function make_canvas_position_local(viewport_point:godot.Vector2):godot.Vector2;
	/**
		Returns a copy of the given [param event] with its coordinates converted from global space to this [CanvasItem]'s local space. If not possible, returns the same [InputEvent] unchanged.
	**/
	@:return_value_meta("required")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(811130057)
	@:hash_compatibility(null)
	@:nativeName("make_input_local")
	@:argMeta(0, ":meta"("required"))
	public function make_input_local(@:meta("required") event:godot.InputEvent):godot.InputEvent;
#if use_properties
	public extern inline function set_visibility_layer(v: Int): Int {
		set_visibility_layer_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_visibility_layer")
	@:native("set_visibility_layer")
	@:argMeta(0, ":meta"("uint32"))
	public function set_visibility_layer_impl(@:meta("uint32") layer:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_visibility_layer")
	@:argMeta(0, ":meta"("uint32"))
	public function set_visibility_layer(@:meta("uint32") layer:Int):Void;

#end
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_visibility_layer")
	public function get_visibility_layer():Int;
	/**
		Set/clear individual bits on the rendering visibility layer. This simplifies editing this [CanvasItem]'s visibility layer.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_visibility_layer_bit")
	@:argMeta(0, ":meta"("uint32"))
	public function set_visibility_layer_bit(@:meta("uint32") layer:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the layer at the given index is set in [member visibility_layer].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("get_visibility_layer_bit")
	@:argMeta(0, ":meta"("uint32"))
	public function get_visibility_layer_bit(@:meta("uint32") layer:Int):Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1037999706)
	@:hash_compatibility(null)
	@:nativeName("set_texture_filter")
	public function set_texture_filter(mode:godot.CanvasItem_TextureFilter):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(121960042)
	@:hash_compatibility(null)
	@:nativeName("get_texture_filter")
	public function get_texture_filter():godot.CanvasItem_TextureFilter;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1716472974)
	@:hash_compatibility(null)
	@:nativeName("set_texture_repeat")
	public function set_texture_repeat(mode:godot.CanvasItem_TextureRepeat):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2667158319.)
	@:hash_compatibility(null)
	@:nativeName("get_texture_repeat")
	public function get_texture_repeat():godot.CanvasItem_TextureRepeat;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1319393776)
	@:hash_compatibility(null)
	@:nativeName("set_clip_children_mode")
	public function set_clip_children_mode(mode:godot.CanvasItem_ClipChildrenMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3581808349.)
	@:hash_compatibility(null)
	@:nativeName("get_clip_children_mode")
	public function get_clip_children_mode():godot.CanvasItem_ClipChildrenMode;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(872218804)
	@:hash_compatibility(null)
	@:nativeName("set_oversampling_with_scale")
	public function set_oversampling_with_scale(enabled:godot.CanvasItem_OversamplingWithScale):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2026097197)
	@:hash_compatibility(null)
	@:nativeName("get_oversampling_with_scale")
	public function get_oversampling_with_scale():godot.CanvasItem_OversamplingWithScale;
	/**
		Emitted when the [CanvasItem] must redraw, [i]after[/i] the related [constant NOTIFICATION_DRAW] notification, and [i]before[/i] [method _draw] is called.
		[b]Note:[/b] Deferred connections do not allow drawing through the [code]draw_*[/code] methods.
	**/
	@:signal
	@:nativeName("draw")
	public var draw : godot.Signal;
	/**
		Emitted when the [CanvasItem]'s visibility changes, either because its own [member visible] property changed or because its visibility in the tree changed (see [method is_visible_in_tree]).
		This signal is emitted [i]after[/i] the related [constant NOTIFICATION_VISIBILITY_CHANGED] notification.
	**/
	@:signal
	@:nativeName("visibility_changed")
	public var visibility_changed : godot.Signal;
	/**
		Emitted when this node becomes hidden, i.e. it's no longer visible in the tree (see [method is_visible_in_tree]).
	**/
	@:signal
	@:nativeName("hidden")
	public var hidden : godot.Signal;
	/**
		Emitted when the [CanvasItem]'s boundaries (position or size) change, or when an action took place that may have affected these boundaries (e.g. changing [member Sprite2D.texture]).
	**/
	@:signal
	@:nativeName("item_rect_changed")
	public var item_rect_changed : godot.Signal;
}