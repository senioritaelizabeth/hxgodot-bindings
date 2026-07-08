/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[EditorInspectorPlugin] allows adding custom property editors to [EditorInspector].
	When an object is edited, the [method _can_handle] function is called and must return [code]true[/code] if the object type is supported.
	If supported, the function [method _parse_begin] will be called, allowing to place custom controls at the beginning of the class.
	Subsequently, the [method _parse_category] and [method _parse_property] are called for every category and property. They offer the ability to add custom controls to the inspector too.
	Finally, [method _parse_end] will be called.
	On each of these calls, the "add" functions can be called.
	To use [EditorInspectorPlugin], register it using the [method EditorPlugin.add_inspector_plugin] method first.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorInspectorPlugin extends godot.RefCounted {
	public function new();
	/**
		Returns [code]true[/code] if this object can be handled by this plugin.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(397768994)
	@:hash_compatibility(null)
	@:nativeName("_can_handle")
	public function _can_handle(object:godot.Object):Bool;
	/**
		Called to allow adding controls at the beginning of the property list for [param object].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3975164845.)
	@:hash_compatibility(null)
	@:nativeName("_parse_begin")
	public function _parse_begin(object:godot.Object):Void;
	/**
		Called to allow adding controls at the beginning of a category in the property list for [param object].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(357144787)
	@:hash_compatibility(null)
	@:nativeName("_parse_category")
	public function _parse_category(object:godot.Object, category:String):Void;
	/**
		Called to allow adding controls at the beginning of a group or a sub-group in the property list for [param object].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(357144787)
	@:hash_compatibility(null)
	@:nativeName("_parse_group")
	public function _parse_group(object:godot.Object, group:String):Void;
	/**
		Called to allow adding property-specific editors to the property list for [param object]. The added editor control must extend [EditorProperty]. Returning [code]true[/code] removes the built-in editor for this property, otherwise allows to insert a custom editor before the built-in one.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1087679910)
	@:hash_compatibility(null)
	@:nativeName("_parse_property")
	public function _parse_property(object:godot.Object, type:godot.Variant_Type, name:String, hint_type:godot.PropertyHint, hint_string:String, usage_flags:godot.PropertyUsageFlags, wide:Bool):Bool;
	/**
		Called to allow adding controls at the end of the property list for [param object].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3975164845.)
	@:hash_compatibility(null)
	@:nativeName("_parse_end")
	public function _parse_end(object:godot.Object):Void;
	/**
		Adds a custom control, which is not necessarily a property editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1496901182)
	@:hash_compatibility(null)
	@:nativeName("add_custom_control")
	public function add_custom_control(control:godot.Control):Void;
	/**
		Adds a property editor for an individual property. The [param editor] control must extend [EditorProperty].
		There can be multiple property editors for a property. If [param add_to_end] is [code]true[/code], this newly added editor will be displayed after all the other editors of the property whose [param add_to_end] is [code]false[/code]. For example, the editor uses this parameter to add an "Edit Region" button for [member Sprite2D.region_rect] below the regular [Rect2] editor.
		[param label] can be used to choose a custom label for the property editor in the inspector. If left empty, the label is computed from the name of the property instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2042698479)
	@:hash_compatibility([3406284123.])
	@:nativeName("add_property_editor")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	@:argMeta(3, ":default_value"("\"\""))
	#if gdscript @:argMeta(3, ":noNullPad"("\"\"")) #end
	public function add_property_editor(property:String, editor:godot.Control, @:default_value("false") #if gdscript @:noNullPad("false") #end add_to_end:Bool = false, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end label:String = "\"\""):Void;
	/**
		Adds an editor that allows modifying multiple properties. The [param editor] control must extend [EditorProperty].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(788598683)
	@:hash_compatibility(null)
	@:nativeName("add_property_editor_for_multiple_properties")
	public function add_property_editor_for_multiple_properties(label:String, properties:godot.PackedStringArray, editor:godot.Control):Void;
}