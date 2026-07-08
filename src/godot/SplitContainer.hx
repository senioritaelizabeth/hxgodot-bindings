/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A container that accepts only two child controls, then arranges them horizontally or vertically and creates a divisor between them. The divisor can be dragged around to change the size relation between the child controls.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class SplitContainer extends godot.Container {
	public function new();
#if use_properties
	/**
		The initial offset of the splitting between the two [Control]s, with [code]0[/code] being at the end of the first [Control].
	**/
	@:index(null)
	@:getter("get_split_offset")
	@:setter("set_split_offset")
	public var split_offset(get, set) : Int;
#else

	/**
		The initial offset of the splitting between the two [Control]s, with [code]0[/code] being at the end of the first [Control].
	**/
	@:index(null)
	@:getter("get_split_offset")
	@:setter("set_split_offset")
	public var split_offset : Int;
#end
#if use_properties
	/**
		If [code]true[/code], the dragger will be disabled and the children will be sized as if the [member split_offset] was [code]0[/code].
	**/
	@:index(null)
	@:getter("is_collapsed")
	@:setter("set_collapsed")
	public var collapsed(get, set) : Bool;
#else

	/**
		If [code]true[/code], the dragger will be disabled and the children will be sized as if the [member split_offset] was [code]0[/code].
	**/
	@:index(null)
	@:getter("is_collapsed")
	@:setter("set_collapsed")
	public var collapsed : Bool;
#end
#if use_properties
	/**
		Enables or disables split dragging.
	**/
	@:index(null)
	@:getter("is_dragging_enabled")
	@:setter("set_dragging_enabled")
	public var dragging_enabled(get, set) : Bool;
#else

	/**
		Enables or disables split dragging.
	**/
	@:index(null)
	@:getter("is_dragging_enabled")
	@:setter("set_dragging_enabled")
	public var dragging_enabled : Bool;
#end
#if !use_properties
	/**
		Determines the dragger's visibility. See [enum DraggerVisibility] for details. This property does not determine whether dragging is enabled or not. Use [member dragging_enabled] for that.
	**/
	@:index(null)
	@:getter("get_dragger_visibility")
	@:setter("set_dragger_visibility")
	public var dragger_visibility : Int;
#end
#if use_properties
	/**
		If [code]true[/code], the [SplitContainer] will arrange its children vertically, rather than horizontally.
		Can't be changed when using [HSplitContainer] and [VSplitContainer].
	**/
	@:index(null)
	@:getter("is_vertical")
	@:setter("set_vertical")
	public var vertical(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [SplitContainer] will arrange its children vertically, rather than horizontally.
		Can't be changed when using [HSplitContainer] and [VSplitContainer].
	**/
	@:index(null)
	@:getter("is_vertical")
	@:setter("set_vertical")
	public var vertical : Bool;
#end
#if use_properties
	/**
		Reduces the size of the drag area and split bar [theme_item split_bar_background] at the beginning of the container.
	**/
	@:index(null)
	@:getter("get_drag_area_margin_begin")
	@:setter("set_drag_area_margin_begin")
	public var drag_area_margin_begin(get, set) : Int;
#else

	/**
		Reduces the size of the drag area and split bar [theme_item split_bar_background] at the beginning of the container.
	**/
	@:index(null)
	@:getter("get_drag_area_margin_begin")
	@:setter("set_drag_area_margin_begin")
	public var drag_area_margin_begin : Int;
#end
#if use_properties
	/**
		Reduces the size of the drag area and split bar [theme_item split_bar_background] at the end of the container.
	**/
	@:index(null)
	@:getter("get_drag_area_margin_end")
	@:setter("set_drag_area_margin_end")
	public var drag_area_margin_end(get, set) : Int;
#else

	/**
		Reduces the size of the drag area and split bar [theme_item split_bar_background] at the end of the container.
	**/
	@:index(null)
	@:getter("get_drag_area_margin_end")
	@:setter("set_drag_area_margin_end")
	public var drag_area_margin_end : Int;
#end
#if use_properties
	/**
		Shifts the drag area in the axis of the container to prevent the drag area from overlapping the [ScrollBar] or other selectable [Control] of a child node.
	**/
	@:index(null)
	@:getter("get_drag_area_offset")
	@:setter("set_drag_area_offset")
	public var drag_area_offset(get, set) : Int;
#else

	/**
		Shifts the drag area in the axis of the container to prevent the drag area from overlapping the [ScrollBar] or other selectable [Control] of a child node.
	**/
	@:index(null)
	@:getter("get_drag_area_offset")
	@:setter("set_drag_area_offset")
	public var drag_area_offset : Int;
#end
#if use_properties
	/**
		Highlights the drag area [Rect2] so you can see where it is during development. The drag area is gold if [member dragging_enabled] is [code]true[/code], and red if [code]false[/code].
	**/
	@:index(null)
	@:getter("is_drag_area_highlight_in_editor_enabled")
	@:setter("set_drag_area_highlight_in_editor")
	public var drag_area_highlight_in_editor(get, set) : Bool;
#else

	/**
		Highlights the drag area [Rect2] so you can see where it is during development. The drag area is gold if [member dragging_enabled] is [code]true[/code], and red if [code]false[/code].
	**/
	@:index(null)
	@:getter("is_drag_area_highlight_in_editor_enabled")
	@:setter("set_drag_area_highlight_in_editor")
	public var drag_area_highlight_in_editor : Bool;
#end
#if use_properties
	public extern inline function set_split_offset(v: Int): Int {
		set_split_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_split_offset")
	@:native("set_split_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_split_offset_impl(@:meta("int32") offset:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_split_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_split_offset(@:meta("int32") offset:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_split_offset")
	public function get_split_offset():Int;
	/**
		Clamps the [member split_offset] value to not go outside the currently possible minimal and maximum values.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clamp_split_offset")
	public function clamp_split_offset():Void;
#if use_properties
	public extern inline function set_collapsed(v: Bool): Bool {
		set_collapsed_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_collapsed")
	@:native("set_collapsed")
	public function set_collapsed_impl(collapsed:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_collapsed")
	public function set_collapsed(collapsed:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_collapsed")
	@:native("is_collapsed")
	public function get_collapsed():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1168273952)
	@:hash_compatibility(null)
	@:nativeName("set_dragger_visibility")
	public function set_dragger_visibility(mode:godot.SplitContainer_DraggerVisibility):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(967297479)
	@:hash_compatibility(null)
	@:nativeName("get_dragger_visibility")
	public function get_dragger_visibility():godot.SplitContainer_DraggerVisibility;
#if use_properties
	public extern inline function set_vertical(v: Bool): Bool {
		set_vertical_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_vertical")
	@:native("set_vertical")
	public function set_vertical_impl(vertical:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_vertical")
	public function set_vertical(vertical:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_vertical")
	@:native("is_vertical")
	public function get_vertical():Bool;
#if use_properties
	public extern inline function set_dragging_enabled(v: Bool): Bool {
		set_dragging_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_dragging_enabled")
	@:native("set_dragging_enabled")
	public function set_dragging_enabled_impl(dragging_enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_dragging_enabled")
	public function set_dragging_enabled(dragging_enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_dragging_enabled")
	@:native("is_dragging_enabled")
	public function get_dragging_enabled():Bool;
#if use_properties
	public extern inline function set_drag_area_margin_begin(v: Int): Int {
		set_drag_area_margin_begin_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_drag_area_margin_begin")
	@:native("set_drag_area_margin_begin")
	@:argMeta(0, ":meta"("int32"))
	public function set_drag_area_margin_begin_impl(@:meta("int32") margin:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_drag_area_margin_begin")
	@:argMeta(0, ":meta"("int32"))
	public function set_drag_area_margin_begin(@:meta("int32") margin:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_drag_area_margin_begin")
	public function get_drag_area_margin_begin():Int;
#if use_properties
	public extern inline function set_drag_area_margin_end(v: Int): Int {
		set_drag_area_margin_end_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_drag_area_margin_end")
	@:native("set_drag_area_margin_end")
	@:argMeta(0, ":meta"("int32"))
	public function set_drag_area_margin_end_impl(@:meta("int32") margin:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_drag_area_margin_end")
	@:argMeta(0, ":meta"("int32"))
	public function set_drag_area_margin_end(@:meta("int32") margin:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_drag_area_margin_end")
	public function get_drag_area_margin_end():Int;
#if use_properties
	public extern inline function set_drag_area_offset(v: Int): Int {
		set_drag_area_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_drag_area_offset")
	@:native("set_drag_area_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_drag_area_offset_impl(@:meta("int32") offset:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_drag_area_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_drag_area_offset(@:meta("int32") offset:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_drag_area_offset")
	public function get_drag_area_offset():Int;
#if use_properties
	public extern inline function set_drag_area_highlight_in_editor(v: Bool): Bool {
		set_drag_area_highlight_in_editor_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_drag_area_highlight_in_editor")
	@:native("set_drag_area_highlight_in_editor")
	public function set_drag_area_highlight_in_editor_impl(drag_area_highlight_in_editor:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_drag_area_highlight_in_editor")
	public function set_drag_area_highlight_in_editor(drag_area_highlight_in_editor:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_drag_area_highlight_in_editor_enabled")
	@:native("is_drag_area_highlight_in_editor_enabled")
	public function get_drag_area_highlight_in_editor():Bool;
	/**
		Returns the drag area [Control]. For example, you can move a pre-configured button into the drag area [Control] so that it rides along with the split bar. Try setting the [Button] anchors to [code]center[/code] prior to the [code]reparent()[/code] call.
		[codeblock]
		$BarnacleButton.reparent($SplitContainer.get_drag_area_control())
		[/codeblock]
		[b]Note:[/b] The drag area [Control] is drawn over the [SplitContainer]'s children, so [CanvasItem] draw objects called from the [Control] and children added to the [Control] will also appear over the [SplitContainer]'s children. Try setting [member Control.mouse_filter] of custom children to [constant Control.MOUSE_FILTER_IGNORE] to prevent blocking the mouse from dragging if desired.
		[b]Warning:[/b] This is a required internal node, removing and freeing it may cause a crash.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(829782337)
	@:hash_compatibility(null)
	@:nativeName("get_drag_area_control")
	public function get_drag_area_control():godot.Control;
	/**
		Signal arguments: (offset: int)
		
		Emitted when the dragger is dragged by user.
	**/
	@:signal
	@:nativeName("dragged")
	@:signal_arg(0, "offset", "int")
	public var dragged : godot.Signal;
	/**
		Emitted when the user starts dragging.
	**/
	@:signal
	@:nativeName("drag_started")
	public var drag_started : godot.Signal;
	/**
		Emitted when the user ends dragging.
	**/
	@:signal
	@:nativeName("drag_ended")
	public var drag_ended : godot.Signal;
}