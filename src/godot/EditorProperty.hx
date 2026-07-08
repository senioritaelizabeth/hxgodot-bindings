/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A custom control for editing properties that can be added to the [EditorInspector]. It is added via [EditorInspectorPlugin].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class EditorProperty extends godot.Container {
	public function new();
#if use_properties
	/**
		Set this property to change the label (if you want to show one).
	**/
	@:index(null)
	@:getter("get_label")
	@:setter("set_label")
	@:reassignOnSubfieldEdit(set_label_impl)
	public var label(get, set) : String;
#else

	/**
		Set this property to change the label (if you want to show one).
	**/
	@:index(null)
	@:getter("get_label")
	@:setter("set_label")
	public var label : String;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property is read-only.
	**/
	@:index(null)
	@:getter("is_read_only")
	@:setter("set_read_only")
	public var read_only(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property is read-only.
	**/
	@:index(null)
	@:getter("is_read_only")
	@:setter("set_read_only")
	public var read_only : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property label is drawn.
	**/
	@:index(null)
	@:getter("is_draw_label")
	@:setter("set_draw_label")
	public var draw_label(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property label is drawn.
	**/
	@:index(null)
	@:getter("is_draw_label")
	@:setter("set_draw_label")
	public var draw_label : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property background is drawn.
	**/
	@:index(null)
	@:getter("is_draw_background")
	@:setter("set_draw_background")
	public var draw_background(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property background is drawn.
	**/
	@:index(null)
	@:getter("is_draw_background")
	@:setter("set_draw_background")
	public var draw_background : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property is checkable.
	**/
	@:index(null)
	@:getter("is_checkable")
	@:setter("set_checkable")
	public var checkable(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property is checkable.
	**/
	@:index(null)
	@:getter("is_checkable")
	@:setter("set_checkable")
	public var checkable : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property is checked.
	**/
	@:index(null)
	@:getter("is_checked")
	@:setter("set_checked")
	public var checked(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property is checked.
	**/
	@:index(null)
	@:getter("is_checked")
	@:setter("set_checked")
	public var checked : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property is drawn with the editor theme's warning color. This is used for editable children's properties.
	**/
	@:index(null)
	@:getter("is_draw_warning")
	@:setter("set_draw_warning")
	public var draw_warning(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property is drawn with the editor theme's warning color. This is used for editable children's properties.
	**/
	@:index(null)
	@:getter("is_draw_warning")
	@:setter("set_draw_warning")
	public var draw_warning : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property can add keys for animation.
	**/
	@:index(null)
	@:getter("is_keying")
	@:setter("set_keying")
	public var keying(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property can add keys for animation.
	**/
	@:index(null)
	@:getter("is_keying")
	@:setter("set_keying")
	public var keying : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property can be deleted by the user.
	**/
	@:index(null)
	@:getter("is_deletable")
	@:setter("set_deletable")
	public var deletable(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property can be deleted by the user.
	**/
	@:index(null)
	@:getter("is_deletable")
	@:setter("set_deletable")
	public var deletable : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property is selectable.
	**/
	@:index(null)
	@:getter("is_selectable")
	@:setter("set_selectable")
	public var selectable(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property is selectable.
	**/
	@:index(null)
	@:getter("is_selectable")
	@:setter("set_selectable")
	public var selectable : Bool;
#end
#if use_properties
	/**
		Used by the inspector, set to [code]true[/code] when the property is using folding.
	**/
	@:index(null)
	@:getter("is_using_folding")
	@:setter("set_use_folding")
	public var use_folding(get, set) : Bool;
#else

	/**
		Used by the inspector, set to [code]true[/code] when the property is using folding.
	**/
	@:index(null)
	@:getter("is_using_folding")
	@:setter("set_use_folding")
	public var use_folding : Bool;
#end
#if use_properties
	/**
		Space distribution ratio between the label and the editing field.
	**/
	@:index(null)
	@:getter("get_name_split_ratio")
	@:setter("set_name_split_ratio")
	public var name_split_ratio(get, set) : Float;
#else

	/**
		Space distribution ratio between the label and the editing field.
	**/
	@:index(null)
	@:getter("get_name_split_ratio")
	@:setter("set_name_split_ratio")
	public var name_split_ratio : Float;
#end
	/**
		When this virtual function is called, you must update your editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_update_property")
	public function _update_property():Void;
	/**
		Called when the read-only status of the property is changed. It may be used to change custom controls into a read-only or modifiable state.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("_set_read_only")
	public function _set_read_only(read_only:Bool):Void;
#if use_properties
	public extern inline function set_label(v: String): String {
		set_label_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_label")
	@:native("set_label")
	public function set_label_impl(text:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_label")
	public function set_label(text:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_label")
	public function get_label():String;
#if use_properties
	public extern inline function set_read_only(v: Bool): Bool {
		set_read_only_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_read_only")
	@:native("set_read_only")
	public function set_read_only_impl(read_only:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_read_only")
	public function set_read_only(read_only:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_read_only")
	@:native("is_read_only")
	public function get_read_only():Bool;
#if use_properties
	public extern inline function set_draw_label(v: Bool): Bool {
		set_draw_label_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_label")
	@:native("set_draw_label")
	public function set_draw_label_impl(draw_label:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_label")
	public function set_draw_label(draw_label:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_draw_label")
	@:native("is_draw_label")
	public function get_draw_label():Bool;
#if use_properties
	public extern inline function set_draw_background(v: Bool): Bool {
		set_draw_background_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_background")
	@:native("set_draw_background")
	public function set_draw_background_impl(draw_background:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_background")
	public function set_draw_background(draw_background:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_draw_background")
	@:native("is_draw_background")
	public function get_draw_background():Bool;
#if use_properties
	public extern inline function set_checkable(v: Bool): Bool {
		set_checkable_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_checkable")
	@:native("set_checkable")
	public function set_checkable_impl(checkable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_checkable")
	public function set_checkable(checkable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_checkable")
	@:native("is_checkable")
	public function get_checkable():Bool;
#if use_properties
	public extern inline function set_checked(v: Bool): Bool {
		set_checked_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_checked")
	@:native("set_checked")
	public function set_checked_impl(checked:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_checked")
	public function set_checked(checked:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_checked")
	@:native("is_checked")
	public function get_checked():Bool;
#if use_properties
	public extern inline function set_draw_warning(v: Bool): Bool {
		set_draw_warning_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_warning")
	@:native("set_draw_warning")
	public function set_draw_warning_impl(draw_warning:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_draw_warning")
	public function set_draw_warning(draw_warning:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_draw_warning")
	@:native("is_draw_warning")
	public function get_draw_warning():Bool;
#if use_properties
	public extern inline function set_keying(v: Bool): Bool {
		set_keying_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_keying")
	@:native("set_keying")
	public function set_keying_impl(keying:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_keying")
	public function set_keying(keying:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_keying")
	@:native("is_keying")
	public function get_keying():Bool;
#if use_properties
	public extern inline function set_deletable(v: Bool): Bool {
		set_deletable_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_deletable")
	@:native("set_deletable")
	public function set_deletable_impl(deletable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_deletable")
	public function set_deletable(deletable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_deletable")
	@:native("is_deletable")
	public function get_deletable():Bool;
	/**
		Returns the edited property. If your editor is for a single property (added via [method EditorInspectorPlugin._parse_property]), then this will return the property.
		[b]Note:[/b] This method could return [code]null[/code] if the editor has not yet been associated with a property. However, in [method _update_property] and [method _set_read_only], this value is [i]guaranteed[/i] to be non-[code]null[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2002593661)
	@:hash_compatibility(null)
	@:nativeName("get_edited_property")
	public function get_edited_property():godot.StringName;
	/**
		Returns the edited object.
		[b]Note:[/b] This method could return [code]null[/code] if the editor has not yet been associated with a property. However, in [method _update_property] and [method _set_read_only], this value is [i]guaranteed[/i] to be non-[code]null[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2050059866)
	@:hash_compatibility(null)
	@:nativeName("get_edited_object")
	public function get_edited_object():godot.Object;
	/**
		Forces a refresh of the property display.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("update_property")
	public function update_property():Void;
	/**
		If any of the controls added can gain keyboard focus, add it here. This ensures that focus will be restored if the inspector is refreshed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1496901182)
	@:hash_compatibility(null)
	@:nativeName("add_focusable")
	public function add_focusable(control:godot.Control):Void;
	/**
		Puts the [param editor] control below the property label. The control must be previously added using [method Node.add_child].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1496901182)
	@:hash_compatibility(null)
	@:nativeName("set_bottom_editor")
	public function set_bottom_editor(editor:godot.Control):Void;
#if use_properties
	public extern inline function set_selectable(v: Bool): Bool {
		set_selectable_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_selectable")
	@:native("set_selectable")
	public function set_selectable_impl(selectable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_selectable")
	public function set_selectable(selectable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_selectable")
	@:native("is_selectable")
	public function get_selectable():Bool;
#if use_properties
	public extern inline function set_use_folding(v: Bool): Bool {
		set_use_folding_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_folding")
	@:native("set_use_folding")
	public function set_use_folding_impl(use_folding:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_folding")
	public function set_use_folding(use_folding:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_using_folding")
	@:native("is_using_folding")
	public function get_use_folding():Bool;
#if use_properties
	public extern inline function set_name_split_ratio(v: Float): Float {
		set_name_split_ratio_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_name_split_ratio")
	@:native("set_name_split_ratio")
	@:argMeta(0, ":meta"("float"))
	public function set_name_split_ratio_impl(@:meta("float") ratio:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_name_split_ratio")
	@:argMeta(0, ":meta"("float"))
	public function set_name_split_ratio(@:meta("float") ratio:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_name_split_ratio")
	public function get_name_split_ratio():Float;
	/**
		Draw property as not selected. Used by the inspector.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("deselect")
	public function deselect():Void;
	/**
		Returns [code]true[/code] if property is drawn as selected. Used by the inspector.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_selected")
	public function is_selected():Bool;
	/**
		Draw property as selected. Used by the inspector.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("select")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function select(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end focusable:Int = -1):Void;
	/**
		Assigns object and property to edit.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4157606280.)
	@:hash_compatibility(null)
	@:nativeName("set_object_and_property")
	public function set_object_and_property(object:godot.Object, property:godot.StringName):Void;
	/**
		Used by the inspector, set to a control that will be used as a reference to calculate the size of the label.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1496901182)
	@:hash_compatibility(null)
	@:nativeName("set_label_reference")
	public function set_label_reference(control:godot.Control):Void;
	/**
		If one or several properties have changed, this must be called. [param field] is used in case your editor can modify fields separately (as an example, Vector3.x). The [param changing] argument avoids the editor requesting this property to be refreshed (leave as [code]false[/code] if unsure).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1822500399)
	@:hash_compatibility([3069422438.])
	@:nativeName("emit_changed")
	@:argMeta(2, ":default_value"("&\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("&\"\"")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function emit_changed(property:godot.StringName, value:Dynamic, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?field:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end changing:Bool = false):Void;
	/**
		Signal arguments: (property: StringName, value: Variant, field: StringName, changing: bool)
		
		Do not emit this manually, use the [method emit_changed] method instead.
	**/
	@:signal
	@:nativeName("property_changed")
	@:signal_arg(0, "property", "StringName")
	@:signal_arg(1, "value", "Variant")
	@:signal_arg(2, "field", "StringName")
	@:signal_arg(3, "changing", "bool")
	public var property_changed : godot.Signal;
	/**
		Signal arguments: (properties: PackedStringArray, value: Array)
		
		Emit it if you want multiple properties modified at the same time. Do not use if added via [method EditorInspectorPlugin._parse_property].
	**/
	@:signal
	@:nativeName("multiple_properties_changed")
	@:signal_arg(0, "properties", "PackedStringArray")
	@:signal_arg(1, "value", "Array")
	public var multiple_properties_changed : godot.Signal;
	/**
		Signal arguments: (property: StringName)
		
		Emit it if you want to add this value as an animation key (check for keying being enabled first).
	**/
	@:signal
	@:nativeName("property_keyed")
	@:signal_arg(0, "property", "StringName")
	public var property_keyed : godot.Signal;
	/**
		Signal arguments: (property: StringName)
		
		Emitted when a property was deleted. Used internally.
	**/
	@:signal
	@:nativeName("property_deleted")
	@:signal_arg(0, "property", "StringName")
	public var property_deleted : godot.Signal;
	/**
		Signal arguments: (property: StringName, value: Variant)
		
		Emit it if you want to key a property with a single value.
	**/
	@:signal
	@:nativeName("property_keyed_with_value")
	@:signal_arg(0, "property", "StringName")
	@:signal_arg(1, "value", "Variant")
	public var property_keyed_with_value : godot.Signal;
	/**
		Signal arguments: (property: StringName, checked: bool)
		
		Emitted when a property was checked. Used internally.
	**/
	@:signal
	@:nativeName("property_checked")
	@:signal_arg(0, "property", "StringName")
	@:signal_arg(1, "checked", "bool")
	public var property_checked : godot.Signal;
	/**
		Emitted when a setting override for the current project is requested.
	**/
	@:signal
	@:nativeName("property_overridden")
	public var property_overridden : godot.Signal;
	/**
		Signal arguments: (property: StringName, favorited: bool)
		
		Emit it if you want to mark a property as favorited, making it appear at the top of the inspector.
	**/
	@:signal
	@:nativeName("property_favorited")
	@:signal_arg(0, "property", "StringName")
	@:signal_arg(1, "favorited", "bool")
	public var property_favorited : godot.Signal;
	/**
		Signal arguments: (property: StringName, pinned: bool)
		
		Emit it if you want to mark (or unmark) the value of a property for being saved regardless of being equal to the default value.
		The default value is the one the property will get when the node is just instantiated and can come from an ancestor scene in the inheritance/instantiation chain, a script or a builtin class.
	**/
	@:signal
	@:nativeName("property_pinned")
	@:signal_arg(0, "property", "StringName")
	@:signal_arg(1, "pinned", "bool")
	public var property_pinned : godot.Signal;
	/**
		Signal arguments: (property: StringName, can_revert: bool)
		
		Emitted when the revertability (i.e., whether it has a non-default value and thus is displayed with a revert icon) of a property has changed.
	**/
	@:signal
	@:nativeName("property_can_revert_changed")
	@:signal_arg(0, "property", "StringName")
	@:signal_arg(1, "can_revert", "bool")
	public var property_can_revert_changed : godot.Signal;
	/**
		Signal arguments: (path: String, resource: Resource)
		
		If you want a sub-resource to be edited, emit this signal with the resource.
	**/
	@:signal
	@:nativeName("resource_selected")
	@:signal_arg(0, "path", "String")
	@:signal_arg(1, "resource", "Resource")
	public var resource_selected : godot.Signal;
	/**
		Signal arguments: (property: StringName, id: int)
		
		Used by sub-inspectors. Emit it if what was selected was an Object ID.
	**/
	@:signal
	@:nativeName("object_id_selected")
	@:signal_arg(0, "property", "StringName")
	@:signal_arg(1, "id", "int")
	public var object_id_selected : godot.Signal;
	/**
		Signal arguments: (path: String, focusable_idx: int)
		
		Emitted when selected. Used internally.
	**/
	@:signal
	@:nativeName("selected")
	@:signal_arg(0, "path", "String")
	@:signal_arg(1, "focusable_idx", "int")
	public var selected : godot.Signal;
}