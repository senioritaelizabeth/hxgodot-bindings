/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is the control that implements property editing in the editor's Settings dialogs, the Inspector dock, etc. To get the [EditorInspector] used in the editor's Inspector dock, use [method EditorInterface.get_inspector].
	[EditorInspector] will show properties in the same order as the array returned by [method Object.get_property_list].
	If a property's name is path-like (i.e. if it contains forward slashes), [EditorInspector] will create nested sections for "directories" along the path. For example, if a property is named [code]highlighting/gdscript/node_path_color[/code], it will be shown as "Node Path Color" inside the "GDScript" section nested inside the "Highlighting" section.
	If a property has [constant PROPERTY_USAGE_GROUP] usage, it will group subsequent properties whose name starts with the property's hint string. The group ends when a property does not start with that hint string or when a new group starts. An empty group name effectively ends the current group. [EditorInspector] will create a top-level section for each group. For example, if a property with group usage is named [code]Collide With[/code] and its hint string is [code]collide_with_[/code], a subsequent [code]collide_with_area[/code] property will be shown as "Area" inside the "Collide With" section. There is also a special case: when the hint string contains the name of a property, that property is grouped too. This is mainly to help grouping properties like [code]font[/code], [code]font_color[/code] and [code]font_size[/code] (using the hint string [code]font_[/code]).
	If a property has [constant PROPERTY_USAGE_SUBGROUP] usage, a subgroup will be created in the same way as a group, and a second-level section will be created for each subgroup.
	[b]Note:[/b] Unlike sections created from path-like property names, [EditorInspector] won't capitalize the name for sections created from groups. So properties with group usage usually use capitalized names instead of snake_cased names.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class EditorInspector extends godot.ScrollContainer {
	public function new();
	/**
		Shows the properties of the given [param object] in this inspector for editing. To clear the inspector, call this method with [code]null[/code].
		[b]Note:[/b] If you want to edit an object in the editor's main inspector, use the [code]edit_*[/code] methods in [EditorInterface] instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3975164845.)
	@:hash_compatibility(null)
	@:nativeName("edit")
	public function edit(object:godot.Object):Void;
	/**
		Gets the path of the currently selected property.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_selected_path")
	public function get_selected_path():String;
	/**
		Returns the object currently selected in this inspector.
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
		Collapses all foldable sections.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("collapse_all_folding")
	public function collapse_all_folding():Void;
	/**
		Expands all foldable sections.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("expand_all_folding")
	public function expand_all_folding():Void;
	/**
		Expands only the foldable sections that contain a revertable (i.e. non-default) property.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("expand_revertable")
	public function expand_revertable():Void;
	/**
		Creates a property editor that can be used by plugin UI to edit the specified property of an [param object].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1429914152)
	@:hash_compatibility(null)
	@:nativeName("instantiate_property_editor")
	@:argMeta(5, ":meta"("uint32"))
	@:argMeta(6, ":default_value"("false"))
	#if gdscript @:argMeta(6, ":noNullPad"("false")) #end
	public static function instantiate_property_editor(object:godot.Object, type:godot.Variant_Type, path:String, hint:godot.PropertyHint, hint_text:String, @:meta("uint32") usage:Int, @:default_value("false") #if gdscript @:noNullPad("false") #end wide:Bool = false):godot.EditorProperty;
	/**
		Creates an inspector with the same configuration as the one used in the editor's Inspector dock. When passing a [LineEdit] into [param filter_line_edit], the inspector will filter its properties based on [member LineEdit.text] whenever [signal LineEdit.text_changed] is emitted.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2419746798.)
	@:hash_compatibility(null)
	@:nativeName("create_default_inspector")
	@:argMeta(0, ":default_value"("null"))
	#if gdscript @:argMeta(0, ":noNullPad"("null")) #end
	public static function create_default_inspector(@:default_value("null") #if gdscript @:noNullPad("null") #end filter_line_edit:godot.LineEdit = null):godot.EditorInspector;
	/**
		Signal arguments: (property: String)
		
		Emitted when a property is selected in the inspector.
	**/
	@:signal
	@:nativeName("property_selected")
	@:signal_arg(0, "property", "String")
	public var property_selected : godot.Signal;
	/**
		Signal arguments: (property: String, value: Variant, advance: bool)
		
		Emitted when a property is keyed in the inspector. Properties can be keyed by clicking the "key" icon next to a property when the Animation panel is toggled.
	**/
	@:signal
	@:nativeName("property_keyed")
	@:signal_arg(0, "property", "String")
	@:signal_arg(1, "value", "Variant")
	@:signal_arg(2, "advance", "bool")
	public var property_keyed : godot.Signal;
	/**
		Signal arguments: (property: String)
		
		Emitted when a property is removed from the inspector.
	**/
	@:signal
	@:nativeName("property_deleted")
	@:signal_arg(0, "property", "String")
	public var property_deleted : godot.Signal;
	/**
		Signal arguments: (resource: Resource, path: String)
		
		Emitted when a resource is selected in the inspector.
	**/
	@:signal
	@:nativeName("resource_selected")
	@:signal_arg(0, "resource", "Resource")
	@:signal_arg(1, "path", "String")
	public var resource_selected : godot.Signal;
	/**
		Signal arguments: (id: int)
		
		Emitted when the Edit button of an [Object] has been pressed in the inspector. This is mainly used in the remote scene tree Inspector.
	**/
	@:signal
	@:nativeName("object_id_selected")
	@:signal_arg(0, "id", "int")
	public var object_id_selected : godot.Signal;
	/**
		Signal arguments: (property: String)
		
		Emitted when a property is edited in the inspector.
	**/
	@:signal
	@:nativeName("property_edited")
	@:signal_arg(0, "property", "String")
	public var property_edited : godot.Signal;
	/**
		Signal arguments: (property: String, checked: bool)
		
		Emitted when a boolean property is toggled in the inspector.
		[b]Note:[/b] This signal is never emitted if the internal [code]autoclear[/code] property enabled. Since this property is always enabled in the editor inspector, this signal is never emitted by the editor itself.
	**/
	@:signal
	@:nativeName("property_toggled")
	@:signal_arg(0, "property", "String")
	@:signal_arg(1, "checked", "bool")
	public var property_toggled : godot.Signal;
	/**
		Emitted when the object being edited by the inspector has changed.
	**/
	@:signal
	@:nativeName("edited_object_changed")
	public var edited_object_changed : godot.Signal;
	/**
		Emitted when a property that requires a restart to be applied is edited in the inspector. This is only used in the Project Settings and Editor Settings.
	**/
	@:signal
	@:nativeName("restart_requested")
	public var restart_requested : godot.Signal;
}