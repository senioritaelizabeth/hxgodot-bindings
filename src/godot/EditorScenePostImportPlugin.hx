/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This plugin type exists to modify the process of importing scenes, allowing to change the content as well as add importer options at every stage of the process.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorScenePostImportPlugin extends godot.RefCounted {
	public function new();
	/**
		Override to add internal import options. These will appear in the 3D scene import dialog. Add options via [method add_import_option] and [method add_import_option_advanced].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_get_internal_import_options")
	@:argMeta(0, ":meta"("int32"))
	public function _get_internal_import_options(@:meta("int32") category:Int):Void;
	/**
		Should return [code]true[/code] to show the given option, [code]false[/code] to hide the given option, or [code]null[/code] to ignore.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3811255416.)
	@:hash_compatibility(null)
	@:nativeName("_get_internal_option_visibility")
	@:argMeta(0, ":meta"("int32"))
	public function _get_internal_option_visibility(@:meta("int32") category:Int, for_animation:Bool, option:String):Dynamic;
	/**
		Should return [code]true[/code] if the 3D view of the import dialog needs to update when changing the given option.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3957349696.)
	@:hash_compatibility(null)
	@:nativeName("_get_internal_option_update_view_required")
	@:argMeta(0, ":meta"("int32"))
	public function _get_internal_option_update_view_required(@:meta("int32") category:Int, option:String):Dynamic;
	/**
		Process a specific node or resource for a given category.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3641982463.)
	@:hash_compatibility(null)
	@:nativeName("_internal_process")
	@:argMeta(0, ":meta"("int32"))
	public function _internal_process(@:meta("int32") category:Int, base_node:godot.Node, node:godot.Node, resource:godot.Resource):Void;
	/**
		Override to add general import options. These will appear in the main import dock on the editor. Add options via [method add_import_option] and [method add_import_option_advanced].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("_get_import_options")
	public function _get_import_options(path:String):Void;
	/**
		Should return [code]true[/code] to show the given option, [code]false[/code] to hide the given option, or [code]null[/code] to ignore.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(298836892)
	@:hash_compatibility(null)
	@:nativeName("_get_option_visibility")
	public function _get_option_visibility(path:String, for_animation:Bool, option:String):Dynamic;
	/**
		Pre Process the scene. This function is called right after the scene format loader loaded the scene and no changes have been made.
		Pre process may be used to adjust internal import options in the [code]"nodes"[/code], [code]"meshes"[/code], [code]"animations"[/code] or [code]"materials"[/code] keys inside [code]get_option_value("_subresources")[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("_pre_process")
	public function _pre_process(scene:godot.Node):Void;
	/**
		Post process the scene. This function is called after the final scene has been configured.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("_post_process")
	public function _post_process(scene:godot.Node):Void;
	/**
		Query the value of an option. This function can only be called from those querying visibility, or processing.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2760726917.)
	@:hash_compatibility(null)
	@:nativeName("get_option_value")
	public function get_option_value(name:godot.StringName):Dynamic;
	/**
		Add a specific import option (name and default value only). This function can only be called from [method _get_import_options] and [method _get_internal_import_options].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(402577236)
	@:hash_compatibility(null)
	@:nativeName("add_import_option")
	public function add_import_option(name:String, value:Dynamic):Void;
	/**
		Add a specific import option. This function can only be called from [method _get_import_options] and [method _get_internal_import_options].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3674075649.)
	@:hash_compatibility([3774155785.])
	@:nativeName("add_import_option_advanced")
	@:argMeta(3, ":default_value"("PropertyHint.PROPERTY_HINT_NONE"))
	#if gdscript @:argMeta(3, ":noNullPad"("PropertyHint.PROPERTY_HINT_NONE")) #end
	@:argMeta(4, ":default_value"("\"\""))
	#if gdscript @:argMeta(4, ":noNullPad"("\"\"")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("6"))
	#if gdscript @:argMeta(5, ":noNullPad"("6")) #end
	public function add_import_option_advanced(type:godot.Variant_Type, name:String, default_value:Dynamic, @:default_value("PropertyHint.PROPERTY_HINT_NONE") #if gdscript @:noNullPad("PropertyHint.PROPERTY_HINT_NONE") #end hint:godot.PropertyHint = godot.PropertyHint.PROPERTY_HINT_NONE, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end hint_string:String = "\"\"", @:meta("int32") @:default_value("6") #if gdscript @:noNullPad("6") #end usage_flags:Int = 6):Void;
}