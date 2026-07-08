/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A container that arranges child controls horizontally or vertically and creates grabbers between them. The grabbers can be dragged around to change the size relations between the child controls.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class SplitContainer extends godot.Container {
	public function new();
#if use_properties
	/**
		Offsets for each dragger in pixels. Each one is the offset of the split between the [Control] nodes before and after the dragger, with [code]0[/code] being the default position. The default position is based on the [Control] nodes expand flags and minimum sizes. See [member Control.size_flags_horizontal], [member Control.size_flags_vertical], and [member Control.size_flags_stretch_ratio].
		If none of the [Control] nodes before the dragger are expanded, the default position will be at the start of the [SplitContainer]. If none of the [Control] nodes after the dragger are expanded, the default position will be at the end of the [SplitContainer]. If the dragger is in between expanded [Control] nodes, the default position will be in the middle, based on the [member Control.size_flags_stretch_ratio]s and minimum sizes.
		[b]Note:[/b] If the split offsets cause [Control] nodes to overlap, the first split will take priority when resolving the positions.
	**/
	@:index(null)
	@:getter("get_split_offsets")
	@:setter("set_split_offsets")
	@:reassignOnSubfieldEdit(set_split_offsets_impl)
	public var split_offsets(get, set) : godot.PackedInt32Array;
#else

	/**
		Offsets for each dragger in pixels. Each one is the offset of the split between the [Control] nodes before and after the dragger, with [code]0[/code] being the default position. The default position is based on the [Control] nodes expand flags and minimum sizes. See [member Control.size_flags_horizontal], [member Control.size_flags_vertical], and [member Control.size_flags_stretch_ratio].
		If none of the [Control] nodes before the dragger are expanded, the default position will be at the start of the [SplitContainer]. If none of the [Control] nodes after the dragger are expanded, the default position will be at the end of the [SplitContainer]. If the dragger is in between expanded [Control] nodes, the default position will be in the middle, based on the [member Control.size_flags_stretch_ratio]s and minimum sizes.
		[b]Note:[/b] If the split offsets cause [Control] nodes to overlap, the first split will take priority when resolving the positions.
	**/
	@:index(null)
	@:getter("get_split_offsets")
	@:setter("set_split_offsets")
	public var split_offsets : godot.PackedInt32Array;
#end
#if use_properties
	/**
		If [code]true[/code], the draggers will be disabled and the children will be sized as if all [member split_offsets] were [code]0[/code].
	**/
	@:index(null)
	@:getter("is_collapsed")
	@:setter("set_collapsed")
	public var collapsed(get, set) : Bool;
#else

	/**
		If [code]true[/code], the draggers will be disabled and the children will be sized as if all [member split_offsets] were [code]0[/code].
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
		Determines the dragger's visibility. This property does not determine whether dragging is enabled or not. Use [member dragging_enabled] for that.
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
		If [code]true[/code], a touch-friendly drag handle will be enabled for better usability on smaller screens. Unlike the standard grabber, this drag handle overlaps the [SplitContainer]'s children and does not affect their minimum separation. The standard grabber will no longer be drawn when this option is enabled.
	**/
	@:index(null)
	@:getter("is_touch_dragger_enabled")
	@:setter("set_touch_dragger_enabled")
	public var touch_dragger_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], a touch-friendly drag handle will be enabled for better usability on smaller screens. Unlike the standard grabber, this drag handle overlaps the [SplitContainer]'s children and does not affect their minimum separation. The standard grabber will no longer be drawn when this option is enabled.
	**/
	@:index(null)
	@:getter("is_touch_dragger_enabled")
	@:setter("set_touch_dragger_enabled")
	public var touch_dragger_enabled : Bool;
#end
#if use_properties
	/**
		Adds extra draggers at the intersection of the draggers of two SplitContainers to allow dragging both at once. This must be set to [code]true[/code] for both SplitContainers, and one needs to be a descendant of the other. They also must be orthogonal (their [member vertical] are different) and the descendant must be next to at least one of the ancestor's draggers (within [theme_item minimum_grab_thickness]).
	**/
	@:index(null)
	@:getter("is_dragging_nested_intersections")
	@:setter("set_drag_nested_intersections")
	public var drag_nested_intersections(get, set) : Bool;
#else

	/**
		Adds extra draggers at the intersection of the draggers of two SplitContainers to allow dragging both at once. This must be set to [code]true[/code] for both SplitContainers, and one needs to be a descendant of the other. They also must be orthogonal (their [member vertical] are different) and the descendant must be next to at least one of the ancestor's draggers (within [theme_item minimum_grab_thickness]).
	**/
	@:index(null)
	@:getter("is_dragging_nested_intersections")
	@:setter("set_drag_nested_intersections")
	public var drag_nested_intersections : Bool;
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
	/**
		The first element of [member split_offsets].
	**/
	@:index(null)
	@:getter("get_split_offset")
	@:setter("set_split_offset")
	public var split_offset(get, set) : Int;
#else

	/**
		The first element of [member split_offsets].
	**/
	@:index(null)
	@:getter("get_split_offset")
	@:setter("set_split_offset")
	public var split_offset : Int;
#end
#if use_properties
	public extern inline function set_split_offsets(v: godot.PackedInt32Array): godot.PackedInt32Array {
		set_split_offsets_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3614634198.)
	@:hash_compatibility(null)
	@:nativeName("set_split_offsets")
	@:native("set_split_offsets")
	public function set_split_offsets_impl(offsets:godot.PackedInt32Array):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3614634198.)
	@:hash_compatibility(null)
	@:nativeName("set_split_offsets")
	public function set_split_offsets(offsets:godot.PackedInt32Array):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("get_split_offsets")
	public function get_split_offsets():godot.PackedInt32Array;
	/**
		Clamps the [member split_offsets] values to ensure they are within valid ranges and do not overlap with each other. When overlaps occur, this method prioritizes one split offset (at index [param priority_index]) by clamping any overlapping split offsets to it.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility([3218959716.])
	@:nativeName("clamp_split_offset")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function clamp_split_offset(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end priority_index:Int = 0):Void;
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
		Returns an [Array] of the drag area [Control]s. These are the interactable [Control] nodes between each child. For example, this can be used to add a pre-configured button to a drag area [Control] so that it rides along with the split bar. Try setting the [Button] anchors to [code]center[/code] prior to the [method Node.reparent] call.
		[codeblock]
		$BarnacleButton.reparent($SplitContainer.get_drag_area_controls()[0])
		[/codeblock]
		[b]Note:[/b] The drag area [Control]s are drawn over the [SplitContainer]'s children, so [CanvasItem] draw objects called from a drag area and children added to it will also appear over the [SplitContainer]'s children. Try setting [member Control.mouse_filter] of custom children to [constant Control.MOUSE_FILTER_IGNORE] to prevent blocking the mouse from dragging if desired.
		[b]Warning:[/b] These are required internal nodes, removing or freeing them may cause a crash.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("get_drag_area_controls")
	public function get_drag_area_controls():Array<godot.Control>;
#if use_properties
	public extern inline function set_touch_dragger_enabled(v: Bool): Bool {
		set_touch_dragger_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_touch_dragger_enabled")
	@:native("set_touch_dragger_enabled")
	public function set_touch_dragger_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_touch_dragger_enabled")
	public function set_touch_dragger_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_touch_dragger_enabled")
	@:native("is_touch_dragger_enabled")
	public function get_touch_dragger_enabled():Bool;
#if use_properties
	public extern inline function set_drag_nested_intersections(v: Bool): Bool {
		set_drag_nested_intersections_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_drag_nested_intersections")
	@:native("set_drag_nested_intersections")
	public function set_drag_nested_intersections_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_drag_nested_intersections")
	public function set_drag_nested_intersections(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_dragging_nested_intersections")
	@:native("is_dragging_nested_intersections")
	public function get_drag_nested_intersections():Bool;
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
		Signal arguments: (offset: int)
		
		Emitted when any dragger is dragged by user.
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